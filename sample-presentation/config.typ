// config.typ
// Shared configuration for both the live slide deck (sample-presentation-slides.typ) and
// the continuous handout (sample-presentation-handout.typ).
//
// content.typ defines its content as a function that takes title-slide/
// pause/slide/speaker-note/handout-note as parameters. Each entry point
// below supplies its own implementations: sample-presentation-slides.typ passes the real
// Touying building blocks (real pagination, animations, speaker notes);
// sample-presentation-handout.typ passes plain, non-paginating stand-ins so the whole
// thing renders as one flowing document instead of a slide deck.

#import "@preview/touying:0.7.4" as touying: *
#import touying.themes.simple: (
  simple-theme,
  title-slide as live-title-slide,
  slide as live-slide,
  pause as live-pause,
  speaker-note as live-speaker-note,
)

#let project(body) = {
  show: simple-theme.with(
    aspect-ratio: "16-9",
    config-common(
      show-notes-on-second-screen: right,
    ),
    config-info(
      title: [Sample Presentation],
      subtitle: [],
      author: [Name],
      date: datetime.today(),
      institution: [Institution],
    ),
  )

  body
}

// Handout notes never show on the live deck.
#let live-handout-note(body) = none

// -- Handout: a single flowing document, no slide pagination ---------------

// Portrait US letter, 12pt body text; no theme/pagination machinery at all.
#let handout-project(body) = {
  set page(paper: "us-letter")
  set text(size: 12pt)

  body
}

#let handout-title-slide(body) = align(center)[#body]

// No animation reveal in a flowing document: everything is simply shown.
#let handout-pause = none

// A multi-subslide callback slide becomes one block showing the final
// subslide's state.
#let handout-slide(repeat: auto, ..bodies) = {
  let n = if repeat == auto { 1 } else { repeat }
  bodies
    .pos()
    .map(b => if type(b) == function { b((subslide: n)) } else { b })
    .sum(default: none)
}

// Speaker notes are presenter-only; never shown in the handout.
#let handout-speaker-note(body) = none

// Handout notes are reader-facing asides, shown inline as a distinct
// annotation.
#let handout-note(body) = [
  #v(0.6em)
  #line(length: 100%, stroke: 0.5pt + gray)
  #text(size: 0.85em, fill: gray.darken(20%))[*Handout note:* #body]
]
