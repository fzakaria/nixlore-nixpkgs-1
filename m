From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coq:_8.19.1_=E2=86=92_8.19.2?=
Date: Wed, 12 Jun 2024 02:41:52 +0000
Message-ID: <318799.c2161995877@nixpkgs.nixlore.dev>
In-Reply-To: <318799@nixpkgs.nixlore.dev>
References: <318799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318799#issuecomment-2161995877
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318799` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  43 packages failed to build:

- compcert (coqPackages.compcert)
- compcert.doc (coqPackages.compcert.doc)
- compcert.lib (coqPackages.compcert.lib)
- compcert.man (coqPackages.compcert.man)
- coqPackages.CoLoR
- coqPackages.HoTT
- coqPackages.ITree
- coqPackages.QuickChick
- coqPackages.VST
- coqPackages.coq-elpi
- coqPackages.coquelicot
- coqPackages.corn
- coqPackages.deriving
- coqPackages.extructures
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gappalib
- coqPackages.hierarchy-builder
- coqPackages.interval
- coqPackages.math-classes
- coqPackages.mathcomp
- coqPackages.mathcomp-algebra
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-analysis
- coqPackages.mathcomp-character
- coqPackages.mathcomp-classical
- coqPackages.mathcomp-field
- coqPackages.mathcomp-fingroup
- coqPackages.mathcomp-infotheo
- coqPackages.mathcomp-real-closed
- coqPackages.mathcomp-solvable
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metacoq
- coqPackages.metacoq-erasure
- coqPackages.metacoq-pcuic
- coqPackages.metacoq-safechecker
- coqPackages.metacoq-template-coq
- coqPackages.multinomials
- coqPackages.paco
- coqPackages.vcfloat
- coqPackages.zorns-lemma
- framac

  29 packages built:

- coq (coqPackages.coq ,coq_8_19)
- coqPackages.Cheerios
- coqPackages.InfSeqExt
- coqPackages.LibHyps
- coqPackages.StructTact
- coqPackages.aac-tactics
- coqPackages.bignums
- coqPackages.ceres
- coqPackages.coq-ext-lib
- coqPackages.coq-lsp
- coqPackages.coq-record-update
- coqPackages.coqide
- coqPackages.coqprime
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.iris
- coqPackages.iris-named-props
- coqPackages.itauto
- coqPackages.mathcomp-bigenough
- coqPackages.mathcomp-finmap
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.paramcoq
- coqPackages.parsec
- coqPackages.reglang
- coqPackages.serapi
- coqPackages.simple-io
- coqPackages.stdpp
- coqPackages.vscoq-language-server
- satallax
