From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlpdf: 2.8 -> 2.8.1
Date: Sun, 04 Jan 2026 21:24:20 +0000
Message-ID: <361338.c3708439105@nixpkgs.nixlore.dev>
In-Reply-To: <361338@nixpkgs.nixlore.dev>
References: <361338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361338#issuecomment-3708439105
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361338`
Commit: `0d3ca3b2639f634ddba68f8beca06c97e2a313f2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ocamlPackages.cpdf

  :white_check_mark: 2 packages built:

- ocamlPackages.camlpdf
- satysfi

---

Error logs: `x86_64-linux`

ocamlPackages.cpdf
<pre>ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot -g -safe-string cpdfpagespec.ml
OCamlMakefile:1076: warning: pattern recipe did not update peer target &#x27;cpdfpagespec.o&#x27;.
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot cpdfposition.mli
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot -g -safe-string cpdfposition.ml
OCamlMakefile:1076: warning: pattern recipe did not update peer target &#x27;cpdfposition.o&#x27;.
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot cpdfpresent.mli
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot -g -safe-string cpdfpresent.ml
OCamlMakefile:1076: warning: pattern recipe did not update peer target &#x27;cpdfpresent.o&#x27;.
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot cpdfmetadata.mli
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot -g -safe-string cpdfmetadata.ml
OCamlMakefile:1076: warning: pattern recipe did not update peer target &#x27;cpdfmetadata.o&#x27;.
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot cpdfbookmarks.mli
ocamlfind ocamlc -package camlpdf -c -annot -bin-annot -bin-annot -g -safe-string cpdfbookmarks.ml
File &quot;cpdfbookmarks.ml&quot;, line 231, characters 41-74:
231 |            (match x.Pdfmarks.target with Pdfdest.NamedDestinationElsewhere _ -&gt; true | _ -&gt; false) ||
                                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Error: Unbound constructor Pdfdest.NamedDestinationElsewhere
make[1]: *** [OCamlMakefile:1076: cpdfbookmarks.cmo] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [OCamlMakefile:761: byte-code] Error 2</pre>
