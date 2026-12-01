# Tag every WMBO-owned CL class (CL:4300001-4309999) with the WMBO producer subset.
# Consumers of cl-base (PCL, BGO, ...) filter on this subset to drop the copy of these
# terms that CL re-exports, so each term reaches them by one route only and older copies
# can't resurrect removed axioms. Obsolete terms are tagged too: their old axioms are zombies as well.
PREFIX owl: <http://www.w3.org/2002/07/owl#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>
PREFIX oboInOwl: <http://www.geneontology.org/formats/oboInOwl#>

INSERT {
  <http://purl.obolibrary.org/obo/cl#BICAN_WMB> a owl:AnnotationProperty ;
    rdfs:subPropertyOf oboInOwl:SubsetProperty ;
    rdfs:comment "CL terms owned and minted by WMBO (CL:4300001-4309999). Imported into CL from wmbo-cl-comp.owl." .
  ?c oboInOwl:inSubset <http://purl.obolibrary.org/obo/cl#BICAN_WMB> .
}
WHERE {
  ?c a owl:Class .
  FILTER(STRSTARTS(STR(?c), "http://purl.obolibrary.org/obo/CL_430"))
}
