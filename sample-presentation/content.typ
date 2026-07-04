// content.typ
// Slide content for Sample Presentation, written once as a function of its building
// blocks so it can render either as live Touying slides (*-slides.typ) or
// as a flowing handout (*-handout.typ).

#let content(title-slide, pause, slide, speaker-note, handout-note) = [
  #title-slide[
    = Sample Presentation
    Presenter Name

    Institution

    #datetime.today().display()
  ]

  #speaker-note[
      Slide note for title page.
  ]

  = First Section

  == First Slide

  Replace this with your content.

  #pause

  Use `#pause` for progressive reveals.

  #handout-note[
      This text appears only on the handout, not on the slides.
  ]
]
