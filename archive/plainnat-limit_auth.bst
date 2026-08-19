% plainnat-limit3.bst – based on plainnat.bst with 3-author limit + et al.

ENTRY
  { address
    author
    booktitle
    chapter
    edition
    editor
    howpublished
    institution
    journal
    key
    month
    note
    number
    organization
    pages
    publisher
    school
    series
    title
    type
    volume
    year
  }
  {}
  { label }

INTEGERS { output.state before.all mid.sentence after.sentence after.block }

STRINGS  { s t }

FUNCTION {format.names}
{ 's :=
  s #1 "{vv~}{ll}" format.name$  % first author
  s #2 "{vv~}{ll}" format.name$  % second author
  s #3 "{vv~}{ll}" format.name$  % third author
  #3 'nameptr :=
  s num.names$ #3 >
    { " et~al." * }
    { "" }
  if$
}

FUNCTION {output.bibitem}
{ newline$
  "\bibitem[" write$
  label write$
  "]{" write$
  cite$ write$
  "}" write$
  newline$
}

FUNCTION {article}
{ output.bibitem
  author format.names write$
  ", " write$
  year write$
  ", \emph{" journal * "}" *
  ", " volume * write$
  number empty$
    { }
    { "(" number * ")" * write$ }
  if$
  pages empty$
    { }
    { ", " pages * write$ }
  if$
  "." write$
  newline$
}

FUNCTION {book}
{ output.bibitem
  author format.names write$
  ", " write$
  title write$
  ", " write$
  publisher write$
  ", " write$
  year write$
  "." write$
  newline$
}

FUNCTION {default.type} { article }

READ

EXECUTE {begin.bib}

ITERATE {call.type$}

EXECUTE {end.bib}
