From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chibi: pass out dir when calling make
Date: Fri, 04 Jul 2025 07:19:02 +0000
Message-ID: <422313.c3034795674@nixpkgs.nixlore.dev>
In-Reply-To: <422313@nixpkgs.nixlore.dev>
References: <422313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422313#issuecomment-3034795674
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422313`
Commit: `fe588e03322b2e660438a22fdbdbea5b5d0a6cc3`

---
### `x86_64-linux`

  :fast_forward: 59 packages marked as broken and skipped:

- akkuPackages.ac-d-bus
- akkuPackages.agave
- akkuPackages.box2d-lite
- akkuPackages.chez-soop
- akkuPackages.chez-stats
- akkuPackages.chez-tk
- akkuPackages.chibi-math-linalg
- akkuPackages.chibi-mecab
- akkuPackages.chibi-ssl
- akkuPackages.chibi-voting
- akkuPackages.chibi-xgboost
- akkuPackages.dataframe
- akkuPackages.dharmalab
- akkuPackages.dockerfile
- akkuPackages.dorodango
- akkuPackages.fectors
- akkuPackages.fs-fatfs
- akkuPackages.fs-partitions
- akkuPackages.gnuplot-pipe
- akkuPackages.http-pixiu
- akkuPackages.in-progress-hash-bimaps
- akkuPackages.in-progress-hash-tables
- akkuPackages.influx-client
- akkuPackages.linenoise
- akkuPackages.loko-srfi
- akkuPackages.mpl
- akkuPackages.mummel
- akkuPackages.ocelotl
- akkuPackages.r6lint
- akkuPackages.r6rs-clos
- akkuPackages.r6rs-coap
- akkuPackages.r6rs-msgpack
- akkuPackages.rapid-analyze-library
- akkuPackages.rapid-args-fold
- akkuPackages.rapid-eliminate-mutable-variables
- akkuPackages.rapid-fix-letrec
- akkuPackages.rapid-graph
- akkuPackages.rapid-library-definition
- akkuPackages.rapid-mapping
- akkuPackages.rapid-read
- akkuPackages.rapid-set
- akkuPackages.rapid-syntax
- akkuPackages.read-char-if
- akkuPackages.scheme-bytestructures
- akkuPackages.shell-quote
- akkuPackages.srfi-179
- akkuPackages.srfi-19
- akkuPackages.srfi-64
- akkuPackages.string-inflection
- akkuPackages.surfage
- akkuPackages.swish
- akkuPackages.tex-parser
- akkuPackages.text-mode
- akkuPackages.thunderchez
- akkuPackages.trivial-tar-writer
- akkuPackages.unpack-assoc
- akkuPackages.wak-ssax
- akkuPackages.wak-sxml-tools
- akkuPackages.yxskaft

  :x: 2 packages failed to build:

- akkuPackages.ufo-timer
- akkuPackages.xyz-modem

  :white_check_mark: 287 packages built:

- akkuPackages.TerribleTLS
- akkuPackages.adios
- akkuPackages.aeolus
- akkuPackages.akku
- akkuPackages.akku-r7rs
- akkuPackages.arew-blake3
- akkuPackages.arew-json
- akkuPackages.arvyy-interface
- akkuPackages.arvyy-mustache
- akkuPackages.bcaine-defstruct
- akkuPackages.bcaine-format
- akkuPackages.bcaine-misc-util
- akkuPackages.bcaine-obj
- akkuPackages.bcaine-sld-stub-expand
- akkuPackages.chez-cmark
- akkuPackages.chez-csv
- akkuPackages.chez-docs
- akkuPackages.chez-gl
- akkuPackages.chez-matrices
- akkuPackages.chez-mit
- akkuPackages.chez-scmutils
- akkuPackages.chez-sockets
- akkuPackages.chez-srfi
- akkuPackages.chibi-app
- akkuPackages.chibi-assert
- akkuPackages.chibi-base64
- akkuPackages.chibi-binary-record
- akkuPackages.chibi-bytevector
- akkuPackages.chibi-char-set
- akkuPackages.chibi-char-set-boundary
- akkuPackages.chibi-config
- akkuPackages.chibi-crypto-md5
- akkuPackages.chibi-crypto-rsa
- akkuPackages.chibi-crypto-sha2
- akkuPackages.chibi-diff
- akkuPackages.chibi-edit-distance
- akkuPackages.chibi-filesystem
- akkuPackages.chibi-html-parser
- akkuPackages.chibi-irregex
- akkuPackages.chibi-iset
- akkuPackages.chibi-locale
- akkuPackages.chibi-match
- akkuPackages.chibi-math-prime
- akkuPackages.chibi-math-stats
- akkuPackages.chibi-mime
- akkuPackages.chibi-monad-environment
- akkuPackages.chibi-net-dns
- akkuPackages.chibi-net-smtp
- akkuPackages.chibi-optional
- akkuPackages.chibi-parse
- akkuPackages.chibi-pathname
- akkuPackages.chibi-quoted-printable
- akkuPackages.chibi-regexp
- akkuPackages.chibi-scribble
- akkuPackages.chibi-show
- akkuPackages.chibi-snow-commands
- akkuPackages.chibi-sqlite3
- akkuPackages.chibi-string
- akkuPackages.chibi-sxml
- akkuPackages.chibi-tar
- akkuPackages.chibi-temp-file
- akkuPackages.chibi-term-ansi
- akkuPackages.chibi-term-edit-line
- akkuPackages.chibi-test
- akkuPackages.chibi-uri
- akkuPackages.chibi-xlib
- akkuPackages.chrisoei-cint
- akkuPackages.chrisoei-test
- akkuPackages.comparators
- akkuPackages.compression
- akkuPackages.conjure
- akkuPackages.cyclone-iset
- akkuPackages.cyclone-iset-base
- akkuPackages.cyclone-iset-constructors
- akkuPackages.cyclone-iset-iterators
- akkuPackages.cyclone-iset-optimize
- akkuPackages.dollar-sign
- akkuPackages.edn
- akkuPackages.fisherro-pipe
- akkuPackages.generators
- akkuPackages.guile-lib
- akkuPackages.hashing
- akkuPackages.ijputils
- akkuPackages.image-formats
- akkuPackages.independentresearch-xattr
- akkuPackages.industria
- akkuPackages.ip-address
- akkuPackages.irc-protocol
- akkuPackages.iteratees
- akkuPackages.jkode-sassy
- akkuPackages.json-tools
- akkuPackages.laesare
- akkuPackages.lassik-dockerfile
- akkuPackages.lassik-shell-quote
- akkuPackages.lassik-string-inflection
- akkuPackages.lassik-trivial-tar-writer
- akkuPackages.lassik-unpack-assoc
- akkuPackages.lcs
- akkuPackages.lightweight-testing
- akkuPackages.macduffie-json
- akkuPackages.machine-code
- akkuPackages.monad
- akkuPackages.nanopass
- akkuPackages.nytpu-contracts
- akkuPackages.nytpu-getopt
- akkuPackages.okmij-ssax
- akkuPackages.oleg
- akkuPackages.packrat
- akkuPackages.pfds
- akkuPackages.pfds-alist
- akkuPackages.pfds-bitwise
- akkuPackages.pfds-bounded-balance-tree
- akkuPackages.pfds-deque
- akkuPackages.pfds-difference-list
- akkuPackages.pfds-fector
- akkuPackages.pfds-fingertree
- akkuPackages.pfds-hash-array-mapped-trie
- akkuPackages.pfds-heap
- akkuPackages.pfds-lazy-list
- akkuPackages.pfds-list-helpers
- akkuPackages.pfds-priority-search-queue
- akkuPackages.pfds-queue
- akkuPackages.pfds-sequence
- akkuPackages.pfds-set
- akkuPackages.pfds-vector
- akkuPackages.postgresql
- akkuPackages.quickcheck
- akkuPackages.r6rs-ad
- akkuPackages.r6rs-arithmetic-fixnums
- akkuPackages.r6rs-base
- akkuPackages.r6rs-bytevectors
- akkuPackages.r6rs-control
- akkuPackages.r6rs-enums
- akkuPackages.r6rs-eval
- akkuPackages.r6rs-exceptions
- akkuPackages.r6rs-files
- akkuPackages.r6rs-hashtables
- akkuPackages.r6rs-io-simple
- akkuPackages.r6rs-lists
- akkuPackages.r6rs-monads
- akkuPackages.r6rs-mongodb
- akkuPackages.r6rs-mutable-pairs
- akkuPackages.r6rs-mutable-strings
- akkuPackages.r6rs-pffi
- akkuPackages.r6rs-programs
- akkuPackages.r6rs-protobuf
- akkuPackages.r6rs-psystem
- akkuPackages.r6rs-r5rs
- akkuPackages.r6rs-redis
- akkuPackages.r6rs-slice
- akkuPackages.r6rs-sorting
- akkuPackages.r6rs-thrift
- akkuPackages.r6rs-unicode
- akkuPackages.r6rs-unicode-reference-unicode0
- akkuPackages.r6rs-unicode-reference-unicode1
- akkuPackages.r6rs-unicode-reference-unicode2
- akkuPackages.r6rs-unicode-reference-unicode3
- akkuPackages.r6rs-unicode-reference-unicode4
- akkuPackages.r6rs-usocket
- akkuPackages.racr
- akkuPackages.rapid-and-let
- akkuPackages.rapid-assume
- akkuPackages.rapid-box
- akkuPackages.rapid-comparator
- akkuPackages.rapid-format
- akkuPackages.rapid-generator
- akkuPackages.rapid-identity
- akkuPackages.rapid-list
- akkuPackages.rapid-match
- akkuPackages.rapid-quasiquote
- akkuPackages.rapid-rbtree
- akkuPackages.rapid-receive
- akkuPackages.rapid-test
- akkuPackages.rapid-vector
- akkuPackages.rapid-vicinity
- akkuPackages.rebottled-cl-pdf
- akkuPackages.rebottled-pregexp
- akkuPackages.rebottled-pstk
- akkuPackages.rebottled-schelog
- akkuPackages.retropikzel-scgi
- akkuPackages.riastradh
- akkuPackages.robin-abbrev
- akkuPackages.robin-directory
- akkuPackages.robin-disjoint-set
- akkuPackages.robin-logger
- akkuPackages.robin-statistics
- akkuPackages.robin-text
- akkuPackages.scheme-langserver
- akkuPackages.scheme-specs
- akkuPackages.sdl2
- akkuPackages.sdl2-image
- akkuPackages.sdl2-mixer
- akkuPackages.sdl2-obj
- akkuPackages.semver
- akkuPackages.seq
- akkuPackages.slib-alist
- akkuPackages.slib-array-for-each
- akkuPackages.slib-array-interpolate
- akkuPackages.slib-byte
- akkuPackages.slib-byte-number
- akkuPackages.slib-chapter-order
- akkuPackages.slib-charplot
- akkuPackages.slib-coerce
- akkuPackages.slib-color
- akkuPackages.slib-color-space
- akkuPackages.slib-common
- akkuPackages.slib-common-lisp-time
- akkuPackages.slib-common-list-functions
- akkuPackages.slib-daylight
- akkuPackages.slib-determinant
- akkuPackages.slib-directory
- akkuPackages.slib-dynamic
- akkuPackages.slib-factor
- akkuPackages.slib-filename
- akkuPackages.slib-format
- akkuPackages.slib-fourier-transform
- akkuPackages.slib-generic-write
- akkuPackages.slib-line-io
- akkuPackages.slib-math-integer
- akkuPackages.slib-math-real
- akkuPackages.slib-minimize
- akkuPackages.slib-modular
- akkuPackages.slib-nbs-iscc
- akkuPackages.slib-posix-time
- akkuPackages.slib-pprint-file
- akkuPackages.slib-pretty-print
- akkuPackages.slib-printf
- akkuPackages.slib-queue
- akkuPackages.slib-random-inexact
- akkuPackages.slib-rationalize
- akkuPackages.slib-resene
- akkuPackages.slib-rev2-procedures
- akkuPackages.slib-saturate
- akkuPackages.slib-scanf
- akkuPackages.slib-soundex
- akkuPackages.slib-string-case
- akkuPackages.slib-string-port
- akkuPackages.slib-string-search
- akkuPackages.slib-subarray
- akkuPackages.slib-time-core
- akkuPackages.slib-time-zone
- akkuPackages.slib-topological-sort
- akkuPackages.slib-tree
- akkuPackages.slib-tzfile
- akkuPackages.slib-uri
- akkuPackages.slib-wt-tree
- akkuPackages.slib-xml-parse
- akkuPackages.spdx
- akkuPackages.spells
- akkuPackages.srfi-156
- akkuPackages.srfi-166
- akkuPackages.srfi-175
- akkuPackages.srfi-180
- akkuPackages.srfi-197
- akkuPackages.srfi-235
- akkuPackages.srfi-28
- akkuPackages.srfi-42
- akkuPackages.srfi-60
- akkuPackages.srfi-63
- akkuPackages.srfi-78
- akkuPackages.struct-pack
- akkuPackages.thunknyc-expand-braces
- akkuPackages.thunknyc-json
- akkuPackages.ufo-coroutines
- akkuPackages.ufo-match
- akkuPackages.ufo-socket
- akkuPackages.ufo-thread-pool
- akkuPackages.ufo-threaded-function
- akkuPackages.ufo-try
- akkuPackages.uuid
- akkuPackages.wak-common
- akkuPackages.wak-fmt
- akkuPackages.wak-foof-loop
- akkuPackages.wak-htmlprag
- akkuPackages.wak-irregex
- akkuPackages.wak-parscheme
- akkuPackages.wak-prometheus
- akkuPackages.wak-riastreams
- akkuPackages.wak-syn-param
- akkuPackages.wak-testeez
- akkuPackages.wak-trc-testing
- akkuPackages.wak-wt-tree
- akkuPackages.xitomatl
- akkuPackages.xunit
- akkuPackages.yasos
- akkuPackages.zabavno
- chibi

---

Error logs: `x86_64-linux`

akkuPackages.ufo-timer
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running test: ./bin/ufo-timer.sps
patching script interpreter paths in ./bin/ufo-timer.sps
./bin/ufo-timer.sps: interpreter directive changed from "#!/usr/bin/env scheme-script" to "/nix/store/lwwj72q1mak7nbf51sgg129zdg3aj09k-chez-scheme-10.2.0/bin/scheme-script"
Exception: attempt to reference unbound identifier hello at line 9, char 11 of ././bin/ufo-timer.sps</pre>

akkuPackages.xyz-modem
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[info] Solving dependencies...
[info] Wrote Akku.lock
[info] Installing the current project
[info] Writing .akku/list
[info] Installing .akku/bin/activate
[info] Installing .akku/bin/activate.fish
[info] Installing .akku/env
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running test: tests/test-xmodem.sps
patching script interpreter paths in tests/test-xmodem.sps
tests/test-xmodem.sps: interpreter directive changed from "#!/usr/bin/env scheme-script" to "/nix/store/lwwj72q1mak7nbf51sgg129zdg3aj09k-chez-scheme-10.2.0/bin/scheme-script"
Exception in rx-prog: rx program not found</pre>
