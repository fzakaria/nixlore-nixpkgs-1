From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.linol: 0.6 -> 0.10
Date: Mon, 09 Jun 2025 00:08:17 +0000
Message-ID: <399596.r2908679484@nixpkgs.nixlore.dev>
In-Reply-To: <399596@nixpkgs.nixlore.dev>
References: <399596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399596#pullrequestreview-2908679484
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, it failed to build `ocamlPackages.dolmen_lsp` on aarch64-darwin...

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8xky4anaihq7zw4mv4xkhziysqqbp836-dolmen-0.10.tbz
source root is dolmen-0.10
setting SOURCE_DATE_EPOCH to timestamp 1718382778 of file "dolmen-0.10/tools/gentests.ml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/d34a10b65dzgszddgpz44m0wqxd2n4zx-linol-lwt-6.patch
patching file src/lsp/main.ml
patching file src/lsp/server.ml
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[1;35mWarning[0m: Cache directories could not be created: Read-only file system;
disabling cache
[3mHint:[0m Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Done: 82% (14/17, 3 left) (jobs: 0)
                                   
Done: 82% (14/17, 3 left) (jobs: 0)
                                   
Done: 77% (31/40, 9 left) (jobs: 0)
                                   
Done: 77% (31/40, 9 left) (jobs: 0)
                                   
Done: 73% (36/49, 13 left) (jobs: 2)
                                    
[2m(cd _build/default && /nix/store/g33vax2gr1mai9vlrg2zigd17xzvz4h7-ocaml-5.3.0/bin/ocamlc.opt -w -40 -g -bin-annot -bin-annot-occurrences -I src/lsp/.main.eobjs/byte -I /nix/store/0z5ahmsk8zdr89iym6a7fnhvba6fxgn3-ocaml5.3.0-fmt-0.10.0/lib/ocaml/5.3.0/site-lib/fmt -I /nix/store/2pwkbv0ipwzkxyqkak450hdgq517f7y9-ocaml5.3.0-spelll-0.4/lib/ocaml/5.3.0/site-lib/spelll -I /nix/store/3p4vj87j9nwsispy66xsb51birk0v938-ocaml5.3.0-hmap-0.8.1/lib/ocaml/5.3.0/site-lib/hmap -I /nix/store/609fj3f7vkk14hgvixp6ylp9yig8yzdc-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian -I /nix/store/609fj3f7vkk14hgvixp6ylp9yig8yzdc-ocaml5.3.0-ocplib-endian-1.2/lib/ocaml/5.3.0/site-lib/ocplib-endian/bigstring -I /nix/store/6462pr63nf3z8qphi6sspa8g3g6d50nh-ocaml5.3.0-seq-0.1/lib/ocaml/5.3.0/site-lib/seq -I /nix/store/64jld9ccb8s4i6aszdbg9l2ngxa9671p-ocaml5.3.0-lwt-5.9.1/lib/ocaml/5.3.0/site-lib/lwt -I /nix/store/64jld9ccb8s4i6aszdbg9l2ngxa9671p-ocaml5.3.0-lwt-5.9.1/lib/ocaml/5.3.0/site-lib/lwt/unix -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/ae -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/class -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/dimacs -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/icnf -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/intf -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/line -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/smtlib2 -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/smtlib2/poly -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/smtlib2/v6 -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/smtlib2/v6_response -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/smtlib2/v6_script -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/std -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/tptp -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/tptp/v6_3_0 -I /nix/store/84174snv1vgzjq6i0wr14yjvk0v3529r-ocaml5.3.0-dolmen-0.10/lib/ocaml/5.3.0/site-lib/dolmen/zf -I /nix/store/an4rvp41c2xklgi9y6l3izsi9k6v3hxv-ocaml5.3.0-menhirLib-20240715/lib/ocaml/5.3.0/site-lib/menhirLib -I /nix/store/dy9jkk8dj87i22x0ssjd26jaiawmy2ji-ocaml5.3.0-dolmen_loop-0.10/lib/ocaml/5.3.0/site-lib/dolmen_loop -I /nix/store/fhinqa3lc04n04in8agdwh8pa0ncjr7f-ocaml5.3.0-uutf-1.0.4/lib/ocaml/5.3.0/site-lib/uutf -I /nix/store/g33vax2gr1mai9vlrg2zigd17xzvz4h7-ocaml-5.3.0/lib/ocaml/threads -I /nix/store/g33vax2gr1mai9vlrg2zigd17xzvz4h7-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/jcfvy1lnqpyzsj716m36d77ir9dqvqll-ocaml5.3.0-linol-lwt-0.10/lib/ocaml/5.3.0/site-lib/linol-lwt -I /nix/store/jvswg3rx995gm8nm3nhb5rp28a8v56nw-ocaml5.3.0-gen-1.1/lib/ocaml/5.3.0/site-lib/gen -I /nix/store/k5d8qs4pjcql01y40cdb8b11pm17lx0z-ocaml5.3.0-linol-0.10/lib/ocaml/5.3.0/site-lib/linol -I /nix/store/k5d8qs4pjcql01y40cdb8b11pm17lx0z-ocaml5.3.0-linol-0.10/lib/ocaml/5.3.0/site-lib/linol/jsonrpc -I /nix/store/k5d8qs4pjcql01y40cdb8b11pm17lx0z-ocaml5.3.0-linol-0.10/lib/ocaml/5.3.0/site-lib/linol/lsp -I /nix/store/l85g2plvlhr5sd7c8icr2f6n5fvcbgcq-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs -I /nix/store/l85g2plvlhr5sd7c8icr2f6n5fvcbgcq-ocaml5.3.0-logs-0.8.0/lib/ocaml/5.3.0/site-lib/logs/fmt -I /nix/store/nh7y6lfyqar70y4az5lvmvk13qksrvwx-ocaml5.3.0-ppx_yojson_conv_lib-0.17.0/lib/ocaml/5.3.0/site-lib/ppx_yojson_conv_lib -I /nix/store/pav4xqwrfl0sq7azlnhh40z00sc9d35v-ocaml5.3.0-lsp-1.22.0/lib/ocaml/5.3.0/site-lib/lsp -I /nix/store/q7hynn33qj5jdxgda2sb091j6hgv8c0n-ocaml5.3.0-dolmen_type-0.10/lib/ocaml/5.3.0/site-lib/dolmen_type -I /nix/store/sgz0nbsh1qln0hbqqrdby4jbylnmhg9i-ocaml5.3.0-trace-0.5/lib/ocaml/5.3.0/site-lib/trace/core -I /nix/store/sv3v76fhqmkfhx6vcrbrs3naw95s4s1v-ocaml5.3.0-jsonrpc-1.22.0/lib/ocaml/5.3.0/site-lib/jsonrpc -I /nix/store/vbnnmjj4zkfx9jh3vfz2h0dqxb794qdg-ocaml5.3.0-yojson-2.2.2/lib/ocaml/5.3.0/site-lib/yojson -I /nix/store/vx2rpl5lh4i1vhbvd5m2p4sl8wkqvn1h-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/x6k6kfmxwdy8nzm9qwhcqn0syan1bmff-ocaml5.3.0-pp_loc-2.1.0/lib/ocaml/5.3.0/site-lib/pp_loc -no-alias-deps -open Dune__exe -o src/lsp/.main.eobjs/byte/dune__exe__State.cmo -c -impl src/lsp/state.ml)[0m
[1mFile "src/lsp/state.ml", line 48, characters 35-38[0m:
48 |       let d = Diagnostic.warn ~loc msg in
                                        [1;31m^^^[0m
[1;31mError[0m: The value [1mmsg[0m has type [1mstring[0m but an expression was expected of type
         [1m[ `MarkupContent of Lsp.Types.MarkupContent.t | `String of string ][0m
Done: 73% (36/49, 13 left) (jobs: 2)
                                    
Done: 77% (38/49, 11 left, 1 failed) (jobs: 1)
```

It should add a patch to change the type signature, similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/dolmen/linol-lwt-6.patch.
