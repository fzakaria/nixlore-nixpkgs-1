From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages: regenerate transitive-broken.yaml
Date: Sat, 15 Feb 2025 11:51:56 +0000
Message-ID: <382295.patch.e22b67b6aa88@nixpkgs.nixlore.dev>
In-Reply-To: <382295@nixpkgs.nixlore.dev>
References: <382295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382295/commits/e22b67b6aa880901a11e394e3006075e0da485cb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    | 360 +-----------------
 1 file changed, 6 insertions(+), 354 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 3ac0ab064ccb..e49ede6d4b71 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -5,7 +5,6 @@
 dont-distribute-packages:
 
  - 4Blocks
- - AC-Vector-Fancy
  - ADPfusion
  - ADPfusionForest
  - ADPfusionSet
@@ -112,8 +111,6 @@ dont-distribute-packages:
  - FieldTrip
  - Fin
  - Finance-Treasury
- - FiniteCategories
- - FiniteCategoriesGraphViz
  - FiniteMap
  - FirstOrderTheory
  - Flint2-Examples
@@ -203,13 +200,10 @@ dont-distribute-packages:
  - HaTeX-meta
  - HaTeX-qq
  - HaVSA
- - HaXPath
  - Hach
  - HarmTrace
  - HasGP
- - Haschoo
  - Hashell
- - HaskRel
  - Hate
  - Hawk
  - Hayoo
@@ -238,7 +232,6 @@ dont-distribute-packages:
  - Javasf
  - JsContracts
  - JsonGrammar
- - JuPyTer-notebook
  - JunkDB-driver-gdbm
  - JunkDB-driver-hashtables
  - KiCS
@@ -332,7 +325,6 @@ dont-distribute-packages:
  - RNAwolf
  - Raincat
  - Ranka
- - Rlang-QQ
  - RollingDirectory
  - S3
  - SBench
@@ -344,7 +336,6 @@ dont-distribute-packages:
  - STLinkUSB
  - STM32-Zombie
  - SVG2Q
- - SciFlow
  - SciFlow-drmaa
  - Scurry
  - SelectSequencesFromMSA
@@ -388,7 +379,6 @@ dont-distribute-packages:
  - TreeCounter
  - Treiber
  - TrieMap
- - TypeClass
  - TypeIlluminator
  - UMM
  - URLT
@@ -445,7 +435,6 @@ dont-distribute-packages:
  - acme-safe
  - activehs
  - actor
- - acts
  - adhoc-network
  - adict
  - adp-multi-monadiccp
@@ -459,12 +448,10 @@ dont-distribute-packages:
  - agentx
  - aip
  - airgql
- - aivika-distributed
  - alg
  - algebra-checkers
  - algebra-sql
  - algebraic
- - algebraic-graphs-io
  - algolia
  - algorithmic-composition-additional
  - algorithmic-composition-basic
@@ -517,14 +504,12 @@ dont-distribute-packages:
  - apiary-redis
  - apiary-session
  - apiary-websockets
- - apigen
  - apis
  - apotiki
  - approx-rand-test
  - arbor-monad-metric-datadog
  - archive-tar-bytestring
  - archlinux-web
- - arduino-copilot
  - arff
  - arghwxhaskell
  - argon
@@ -557,8 +542,6 @@ dont-distribute-packages:
  - audiovisual
  - aura
  - authoring
- - autoapply
- - automata
  - autonix-deps-kf5
  - avers
  - avers-api
@@ -586,11 +569,10 @@ dont-distribute-packages:
  - axel
  - axiom
  - azimuth-hs
+ - aztecs-sdl
  - azure-functions-worker
  - azure-service-api
  - azure-servicebus
- - b-tree
- - b9
  - babylon
  - backblaze-b2-hs
  - backdropper
@@ -640,9 +622,7 @@ dont-distribute-packages:
  - bindings-apr-util
  - bindings-linux-videodev2
  - bindings-ppdev
- - bindynamic
  - binembed-example
- - binrep
  - bioace
  - bioalign
  - biofasta
@@ -698,7 +678,6 @@ dont-distribute-packages:
  - botan-low
  - both
  - bound-gen
- - breakout
  - bricks
  - bricks-internal-test
  - bricks-parsec
@@ -719,14 +698,12 @@ dont-distribute-packages:
  - buster-network
  - butterflies
  - bytable
- - bytestring-builder-varword
  - bytestring-read
  - bytetrie
  - ca
  - cabal-bounds
  - cabal-cache
  - cabal-cargs
- - cabal-fix
  - cabal-query
  - cabal-scaffold
  - cabal-test
@@ -758,10 +735,6 @@ dont-distribute-packages:
  - cas-hashable-s3
  - cas-store
  - casadi-bindings
- - casadi-bindings-control
- - casadi-bindings-core
- - casadi-bindings-ipopt-interface
- - casadi-bindings-snopt-interface
  - cash
  - casr-logbook-html
  - casr-logbook-meta
@@ -781,7 +754,6 @@ dont-distribute-packages:
  - cef3-simple
  - ceilometer-common
  - celtchar
- - cerberus
  - cereal-enumerator
  - cereal-io-streams
  - cereal-streams
@@ -794,9 +766,7 @@ dont-distribute-packages:
  - chapelure
  - charade
  - chart-cli
- - chart-svg
  - chart-svg-various
- - chart-svg_0_8_0_3
  - chart-unit
  - chassis
  - chatty
@@ -848,9 +818,7 @@ dont-distribute-packages:
  - click-clack
  - clickhouse-haskell
  - clifford
- - climb
  - clippings
- - cloud-haskell
  - cloud-seeder
  - cloudyfs
  - clr-bindings
@@ -869,14 +837,12 @@ dont-distribute-packages:
  - codec-libevent
  - codec-rpm
  - codemonitor
- - codet-plugin
  - coformat
  - cognimeta-utils
  - coinbase-exchange
  - coincident-root-loci
  - colada
  - collapse-duplication
- - collection-json
  - collections-base-instances
  - color-counter
  - colorless-http-client
@@ -955,24 +921,12 @@ dont-distribute-packages:
  - convertible-ascii
  - convertible-text
  - coordinate
- - copilot
  - copilot-cbmc
- - copilot-frp-sketch
- - copilot-language
- - copilot-language_4_2
- - copilot-libraries
- - copilot-libraries_4_2
  - copilot-sbv
- - copilot-theorem
- - copilot-theorem_4_2
- - copilot-verifier
- - copilot_4_2
- - corenlp-parser
  - coroutine-enumerator
  - coroutine-iteratee
  - couch-simple
  - couchdb-enumerator
- - cpkg
  - cprng-aes
  - cprng-aes-effect
  - cql-io-tinylog
@@ -994,11 +948,6 @@ dont-distribute-packages:
  - crf-chain2-tiers
  - criu-rpc
  - cron-compat
- - crucible
- - crucible-llvm
- - crucible-symio
- - crux
- - crux-llvm
  - crypto-classical
  - crypto-conduit
  - crypto-pubkey
@@ -1014,11 +963,9 @@ dont-distribute-packages:
  - ctpl
  - cube
  - curryer-rpc
- - cursor-fuzzy-time-gen
  - cv-combinators
  - cypher
  - dahdit-midi
- - dahdit-network
  - dahdit-test
  - daino
  - dapi
@@ -1033,8 +980,6 @@ dont-distribute-packages:
  - data-basic
  - data-cycle
  - data-default-extra
- - data-effects
- - data-effects-th
  - data-layer
  - data-lens-ixset
  - data-object-json
@@ -1070,7 +1015,6 @@ dont-distribute-packages:
  - ddc-war
  - ddci-core
  - debug
- - decidable
  - decimal-arithmetic
  - dedukti
  - deeplearning-hs
@@ -1081,9 +1025,7 @@ dont-distribute-packages:
  - definitive-parser
  - definitive-reactive
  - definitive-sound
- - defun
  - deka-tests
- - delaunay
  - delicious
  - delimited-text
  - delimiter-separated
@@ -1124,35 +1066,12 @@ dont-distribute-packages:
  - dingo-widgets
  - diplomacy-server
  - direct-rocksdb
- - directory-contents
  - dirfiles
  - discogs-haskell
  - discord-gateway
  - discord-hs
- - discord-register
  - discord-rest
- - distributed-fork
- - distributed-fork-aws-lambda
- - distributed-process
- - distributed-process-async
  - distributed-process-azure
- - distributed-process-client-server
- - distributed-process-ekg
- - distributed-process-execution
- - distributed-process-extras
- - distributed-process-fsm
- - distributed-process-lifted
- - distributed-process-monad-control
- - distributed-process-p2p
- - distributed-process-platform
- - distributed-process-registry
- - distributed-process-simplelocalnet
- - distributed-process-supervisor
- - distributed-process-systest
- - distributed-process-task
- - distributed-process-tests
- - distributed-process-zookeeper
- - distributed-static
  - distribution-plot
  - dixi
  - dl-fedora
@@ -1163,15 +1082,12 @@ dont-distribute-packages:
  - dobutokO-poetry
  - dobutokO-poetry-general
  - dobutokO-poetry-general-languages
- - dobutokO2
  - dobutokO3
  - dobutokO4
  - doc-review
- - doi
  - dojang
  - domaindriven
  - dormouse-client
- - dotparse
  - dovetail
  - dovetail-aeson
  - dow
@@ -1190,7 +1106,6 @@ dont-distribute-packages:
  - dtd
  - dvda
  - dynamic-cabal
- - dynamic-pipeline
  - dynamic-plot
  - dynamic-pp
  - dynobud
@@ -1203,18 +1118,10 @@ dont-distribute-packages:
  - edge
  - edges
  - editable
- - edits
  - effect-monad
  - effective-aspects-mzv
  - eflint
- - egison
- - egison-pattern-src-haskell-mode
- - egison-pattern-src-th-mode
- - egison-quote
- - egison-tutorial
- - ekg
  - ekg-carbon
- - ekg-wai
  - elasticsearch-interchange
  - electrs-client
  - elerea-examples
@@ -1224,7 +1131,6 @@ dont-distribute-packages:
  - emacs-keys
  - emailparse
  - embroidery
- - emd
  - engine-io-growler
  - engine-io-snap
  - engine-io-wai
@@ -1247,15 +1153,6 @@ dont-distribute-packages:
  - esotericbot
  - esqueleto-postgis
  - esqueleto-streaming
- - essence-of-live-coding-PortMidi
- - essence-of-live-coding-gloss
- - essence-of-live-coding-gloss-example
- - essence-of-live-coding-pulse
- - essence-of-live-coding-pulse-example
- - essence-of-live-coding-quickcheck
- - essence-of-live-coding-vivid
- - essence-of-live-coding-warp
- - estimators
  - estreps
  - eternity
  - eternity-timestamped
@@ -1267,7 +1164,6 @@ dont-distribute-packages:
  - ethereum-merkle-patricia-db
  - eths-rlp
  - euphoria
- - evdev-streamly
  - event-monad
  - eventful-core
  - eventful-dynamodb
@@ -1276,7 +1172,6 @@ dont-distribute-packages:
  - eventful-sql-common
  - eventful-sqlite
  - eventful-test-helpers
- - eventloop
  - eventsource-geteventstore-store
  - eventsource-store-specs
  - eventsource-stub-store
@@ -1301,15 +1196,12 @@ dont-distribute-packages:
  - extensible-skeleton
  - extract-dependencies
  - factual-api
- - fadno
  - fair
- - fallingblocks
  - family-tree
  - fast-arithmetic
  - fast-bech32
  - fastcdc
  - fastirc
- - fastparser
  - fault-tree
  - fay-base
  - fay-builder
@@ -1327,7 +1219,6 @@ dont-distribute-packages:
  - feature-flipper-postgres
  - fedora-composes
  - fedora-img-dl
- - feed-gipeda
  - feed-translator
  - feed2lj
  - feed2twitter
@@ -1340,19 +1231,15 @@ dont-distribute-packages:
  - feldspar-compiler
  - feldspar-language
  - festung
- - fficxx
  - ffmpeg-tutorials
  - ficketed
  - filepath-crypto
  - filepath-io-access
- - filesystem-abstractions
  - filesystem-enumerator
  - fin-int
  - find-clumpiness
  - findhttp
- - finitary
  - finitary-derive
- - finitary-optics
  - finite-table
  - firstify
  - fishfood
@@ -1381,16 +1268,13 @@ dont-distribute-packages:
  - foldl-transduce-attoparsec
  - follower
  - foo
- - formal
  - format
  - format-status
- - forml
  - formlets
  - formlets-hsp
  - forms-data-format
  - forsyde-deep
  - forth-hll
- - fortran-src-extras
  - foscam-directory
  - foscam-sort
  - fpco-api
@@ -1424,7 +1308,6 @@ dont-distribute-packages:
  - frpnow-gtk
  - frpnow-gtk3
  - frpnow-vty
- - fs-api
  - ftdi
  - ftp-client-conduit
  - ftree
@@ -1435,19 +1318,16 @@ dont-distribute-packages:
  - funcons-simple
  - funcons-tools
  - function-combine
- - functional-arrow
  - functor
  - functor-combo
  - functor-monad
  - funflow
  - funflow-nix
  - funion
- - funnyprint
  - funsat
  - fwgl-glfw
  - g2
  - g2q
- - g3p-hash
  - gact
  - galois-fft
  - galois-field
@@ -1476,7 +1356,6 @@ dont-distribute-packages:
  - geni-util
  - geniconvert
  - geniserver
- - genvalidity-network-uri
  - geodetic
  - geolite-csv
  - getemx
@@ -1487,7 +1366,6 @@ dont-distribute-packages:
  - ghc-mod
  - ghc-plugs-out
  - ghc-session
- - ghci-pretty
  - ghcjs-dom-webkit
  - ghcjs-hplay
  - ght
@@ -1503,7 +1381,6 @@ dont-distribute-packages:
  - gitdo
  - github-data
  - github-webhook-handler-snap
- - github-workflow-commands
  - gitlib-cross
  - gitlib-s3
  - gitson
@@ -1521,9 +1398,7 @@ dont-distribute-packages:
  - gloss-devil
  - gloss-raster-accelerate
  - gloss-sodium
- - glpk-hs
  - gltf-loader
- - glualint
  - gmap
  - gmndl
  - gnome-desktop
@@ -1533,11 +1408,9 @@ dont-distribute-packages:
  - goal-graphical
  - goal-probability
  - goal-simulation
- - goat
  - goatee-gtk
  - google-drive
  - google-mail-filters
- - google-maps-geocoding
  - googleplus
  - gore-and-ash-actor
  - gore-and-ash-async
@@ -1574,9 +1447,6 @@ dont-distribute-packages:
  - graphtype
  - graphula
  - greencard-lib
- - grenade
- - greskell
- - greskell-websocket
  - grid-proto
  - gridbounds
  - gridland
@@ -1592,7 +1462,6 @@ dont-distribute-packages:
  - groundhog-th
  - grpc-etcd-client
  - grpc-haskell
- - grpc-spec
  - gruff
  - gruff-examples
  - gsc-weighting
@@ -1610,10 +1479,7 @@ dont-distribute-packages:
  - gtk2hs-cast-gtksourceview2
  - gtkimageview
  - gtkrsync
- - gtvm-hs
  - guarded-rewriting
- - guess-combinator
- - h3spec
  - hOff-display
  - hPDB
  - hPDB-examples
@@ -1652,7 +1518,6 @@ dont-distribute-packages:
  - hall-symbols
  - halma-gui
  - halma-telegram-bot
- - hamilton
  - hamusic
  - hans-pcap
  - happlets-lib-gtk
@@ -1673,14 +1538,12 @@ dont-distribute-packages:
  - happstack-ixset
  - happstack-plugins
  - happstack-state
- - happstack-static-routing
  - happybara-webkit
  - haquil
  - hardware-edsl
  - hark
  - harmony
  - haroonga-httpd
- - harpie-numhask
  - has-th
  - hasbolt
  - hascat
@@ -1692,7 +1555,6 @@ dont-distribute-packages:
  - hashable-accelerate
  - hashflare
  - hask-home
- - haskanoid
  - haskdeep
  - haskeem
  - haskell-admin
@@ -1747,11 +1609,9 @@ dont-distribute-packages:
  - haskelm
  - haskey
  - haskey-mtl
- - haskgame
  - hasklepias
  - haskoin-bitcoind
  - haskoin-crypto
- - haskoin-node
  - haskoin-protocol
  - haskoin-script
  - haskoon
@@ -1772,18 +1632,9 @@ dont-distribute-packages:
  - haslo
  - hasloGUI
  - hasmtlib
- - hasql-cursor-query
  - hasql-postgres
  - hasql-postgres-options
  - hasql-queue
- - hasql-streams-conduit
- - hasql-streams-core
- - hasql-streams-example
- - hasql-streams-pipes
- - hasql-streams-streaming
- - hasql-streams-streamly
- - hasqlator-mysql
- - hasqly-mysql
  - hastache-aeson
  - haste-app
  - haste-gapi
@@ -1824,7 +1675,6 @@ dont-distribute-packages:
  - hedgehog-checkers-lens
  - hedgehog-gen-json
  - hedis-pile
- - heftia
  - heist-aeson
  - helic
  - helics
@@ -1858,7 +1708,6 @@ dont-distribute-packages:
  - hgeometry-ipe
  - hgeometry-svg
  - hgithub
- - hi
  - hiccup
  - hie-core
  - hierarchical-clustering-diagrams
@@ -1888,8 +1737,6 @@ dont-distribute-packages:
  - hjsonschema
  - hjugement-cli
  - hlcm
- - hledger-api
- - hlrdb
  - hls
  - hls-call-hierarchy-plugin
  - hls-exactprint-utils
@@ -1901,14 +1748,11 @@ dont-distribute-packages:
  - hmep
  - hmt-diagrams
  - hnormalise
- - hoauth2-demo
- - hoauth2-providers-tutorial
  - hob
  - hogre
  - hogre-examples
  - holy-project
  - hommage
- - homotuple
  - hood
  - hoodie
  - hoodle
@@ -1922,7 +1766,6 @@ dont-distribute-packages:
  - hoppy-docs
  - hoppy-runtime
  - hoppy-std
- - hotel-california
  - hotswap
  - hp2any-graph
  - hp2any-manager
@@ -1942,7 +1785,6 @@ dont-distribute-packages:
  - hps-cairo
  - hpython
  - hq
- - hquantlib
  - hranker
  - hreq-client
  - hreq-conduit
@@ -1953,10 +1795,6 @@ dont-distribute-packages:
  - hs-functors
  - hs-gen-iface
  - hs-ix
- - hs-opentelemetry-awsxray
- - hs-opentelemetry-instrumentation-tasty
- - hs-opentelemetry-sdk
- - hs-opentelemetry-utils-exceptions
  - hs-pkpass
  - hs-profunctors
  - hs-sdl-term-emulator
@@ -1977,7 +1815,6 @@ dont-distribute-packages:
  - hscassandra
  - hscope
  - hsdev
- - hsendxmpp
  - hsfacter
  - hsinspect-lsp
  - hslogstash
@@ -2010,20 +1847,15 @@ dont-distribute-packages:
  - hsyslog-tcp
  - html-kure
  - html2hamlet
- - htmx-lucid
- - htmx-servant
  - htoml-parse
  - htsn-import
  - http-client-auth
  - http-client-rustls
  - http-enumerator
- - http-exchange
- - http-exchange-instantiations
  - http-response-decoder
  - http2-client-grpc
  - http2-grpc-proto-lens
  - http2-grpc-proto3-wire
- - http3
  - https-everywhere-rules
  - https-everywhere-rules-raw
  - httpspec
@@ -2072,7 +1904,6 @@ dont-distribute-packages:
  - hyloutils
  - hyperbole
  - hyperpublic
- - i
  - iException
  - ide-backend
  - ide-backend-server
@@ -2129,13 +1960,11 @@ dont-distribute-packages:
  - intro-prelude
  - introduction-test
  - intset
- - invertible-hlist
  - io-classes-mtl
  - ion
  - ipatch
  - ipc
  - ipld-cid
- - ipprint
  - iptadmin
  - irc-fun-bot
  - irc-fun-client
@@ -2181,7 +2010,6 @@ dont-distribute-packages:
  - jespresso
  - jmacro-rpc-happstack
  - jmacro-rpc-snap
- - job
  - jobs-ui
  - join
  - jordan-openapi
@@ -2189,11 +2017,9 @@ dont-distribute-packages:
  - jordan-servant-client
  - jordan-servant-openapi
  - jordan-servant-server
- - jot
  - jsc
  - jsmw
  - json-ast-json-encoder
- - json-autotype
  - json-b
  - json-enumerator
  - json-incremental-decoder
@@ -2202,12 +2028,8 @@ dont-distribute-packages:
  - json-query
  - json-rpc-client
  - json-schema
- - json-spec-elm
- - json-spec-elm-servant
- - json-spec-openapi
  - json-state
  - json-togo
- - json-tokens
  - json2-hdbc
  - json2sg
  - jsons-to-schema
@@ -2254,7 +2076,6 @@ dont-distribute-packages:
  - keyword-args
  - kicad-data
  - kif-parser
- - kind-rational
  - kit
  - kmeans-par
  - kmeans-vector
@@ -2266,7 +2087,6 @@ dont-distribute-packages:
  - kubernetes-client
  - kure-your-boilerplate
  - kurita
- - kvitable
  - laborantin-hs
  - labsat
  - labyrinth
@@ -2314,7 +2134,6 @@ dont-distribute-packages:
  - lawful-classes-hedgehog
  - lawful-classes-quickcheck
  - layered-state
- - layers-game
  - layouting
  - lazy-hash-cache
  - lda
@@ -2379,8 +2198,6 @@ dont-distribute-packages:
  - liquidhaskell-cabal-demo
  - list-t-attoparsec
  - list-t-html-parser
- - list-tuple
- - list-witnesses
  - list1
  - listenbrainz-client
  - liszt
@@ -2394,7 +2211,6 @@ dont-distribute-packages:
  - llvm-general
  - llvm-general-quote
  - llvm-hs-pretty
- - llvm-pretty-bc-parser
  - llvm-tools
  - lmonad-yesod
  - lnd-client
@@ -2409,7 +2225,6 @@ dont-distribute-packages:
  - log-utils
  - log4hs
  - logging-effect-extra
- - logic-classes
  - lojban
  - lojysamban
  - lol
@@ -2420,21 +2235,17 @@ dont-distribute-packages:
  - lol-tests
  - lol-typing
  - loli
- - longshot
- - looksee
  - looksee-trip
  - loop-effin
  - lorentz
  - lostcities
  - loup
- - lp-diagrams
  - lrucaching-haxl
  - ls-usb
  - lsystem
  - luachunk
  - lucid-colonnade
  - lucienne
- - lui
  - luminance-samples
  - lvish
  - lz4-conduit
@@ -2447,7 +2258,6 @@ dont-distribute-packages:
  - mackerel-client
  - macosx-make-standalone
  - magic-wormhole
- - magicbane
  - mahoro
  - maid
  - mailgun
@@ -2478,11 +2288,9 @@ dont-distribute-packages:
  - markdown-pap
  - markdown2svg
  - markov-processes
- - markup
  - marmalade-upload
  - marquise
  - marvin
- - marxup
  - masakazu-bot
  - massiv-persist
  - matchers
@@ -2513,13 +2321,11 @@ dont-distribute-packages:
  - metar-http
  - metronome
  - micro-gateway
- - microdns
  - microformats2-types
  - midimory
  - mighttpd
  - minecraft-data
  - minesweeper
- - mini-egison
  - minilight
  - minilight-lua
  - minimung
@@ -2535,10 +2341,8 @@ dont-distribute-packages:
  - mlist
  - mmsyn6ukr
  - mmsyn7h
- - mmsyn7l
  - mmsyn7s
  - mmsyn7ukr
- - mmsyn7ukr-array
  - mmtl-base
  - moan
  - modify-fasta
@@ -2546,15 +2350,10 @@ dont-distribute-packages:
  - modular-prelude-classy
  - modularity
  - modulo
- - moffy-samples-gtk3
- - moffy-samples-gtk3-run
- - moffy-samples-gtk4
- - moffy-samples-gtk4-run
  - mole
  - monad-connect
  - monad-exception
  - monad-http
- - monad-metrics-extensible
  - monad-state
  - monad-stlike-stm
  - monadiccp-gecode
@@ -2566,13 +2365,10 @@ dont-distribute-packages:
  - monte-carlo
  - moo
  - moo-nad
- - moonshine
  - morley
  - morley-client
  - morley-prelude
  - morley-upgradeable
- - morloc
- - morpheus-graphql
  - morphisms-functors-inventory
  - motor
  - motor-diagrams
@@ -2636,7 +2432,6 @@ dont-distribute-packages:
  - musicxml2
  - mutable-iter
  - mute-unmute
- - mvc-updates
  - mvclient
  - mwc-random-accelerate
  - mwc-random-monad
@@ -2645,16 +2440,13 @@ dont-distribute-packages:
  - mxnet-nn
  - myTestlll
  - mysnapsession-example
- - mysql-haskell-nem
  - mysql-haskell-openssl
  - mysql-simple-typed
- - mywatch
  - mywork
  - n2o-web
  - nakadi-client
  - named-servant-client
  - named-servant-server
- - named-text
  - nanq
  - national-australia-bank
  - nats-queue
@@ -2664,11 +2456,7 @@ dont-distribute-packages:
  - nero-wai
  - nero-warp
  - nested-routes
- - net-spider
- - net-spider-cli
  - net-spider-pangraph
- - net-spider-rpl
- - net-spider-rpl-cli
  - netcore
  - netlines
  - netstring-enumerator
@@ -2688,10 +2476,7 @@ dont-distribute-packages:
  - network-rpca
  - network-stream
  - network-topic-models
- - network-transport-inmemory
- - network-uri-json
  - network-websocket
- - neural
  - neuron
  - newsletter-mailgun
  - newsynth
@@ -2726,7 +2511,6 @@ dont-distribute-packages:
  - numeric-optimization-ad
  - numerical
  - numhask-hedgehog
- - numhask-histogram
  - numhask-range
  - numhask-test
  - nyan
@@ -2765,7 +2549,6 @@ dont-distribute-packages:
  - openpgp-crypto-api
  - openssh-github-keys
  - opentelemetry-lightstep
- - opentelemetry-plugin
  - opentok
  - opentracing-http-client
  - opentracing-jaeger
@@ -2773,7 +2556,6 @@ dont-distribute-packages:
  - opentracing-zipkin-common
  - opentracing-zipkin-v1
  - opentracing-zipkin-v2
- - optima-for-hasql
  - optimal-blocks
  - optimusprime
  - optparse-enum
@@ -2783,8 +2565,6 @@ dont-distribute-packages:
  - orgstat
  - osm-download
  - otp-authenticator
- - outsort
- - overeasy
  - overload
  - package-o-tron
  - padKONTROL
@@ -2801,7 +2581,6 @@ dont-distribute-packages:
  - papa-implement
  - papa-lens
  - papa-semigroupoids
- - paprika
  - par-dual
  - parallel-tree-search
  - parco-attoparsec
@@ -2830,29 +2609,21 @@ dont-distribute-packages:
  - penny
  - penny-bin
  - penny-lib
- - penrose
  - peparser
  - perdure
- - perf
  - perf-analysis
- - perf_0_14_0_1
  - perfecthash
  - periodic-client
  - periodic-client-exe
  - periodic-server
  - perm
  - permutations
- - persistable-record
- - persistable-types-HDBC-pg
  - persistent-audit
  - persistent-event-source
  - persistent-eventsource
  - persistent-hssqlppp
  - persistent-map
- - persistent-mysql-haskell
- - persistent-mysql-pure
  - persistent-protobuf
- - persistent-relational-record
  - persona-idp
  - peyotls
  - peyotls-codec
@@ -2880,7 +2651,6 @@ dont-distribute-packages:
  - pianola
  - pier
  - pine
- - ping
  - pinpon
  - pipe-enumerator
  - pipes-attoparsec-streaming
@@ -2901,15 +2671,12 @@ dont-distribute-packages:
  - piyo
  - pkgtreediff
  - planet-mitchell
- - playlists-http
  - plocketed
  - plugins-auto
  - png-file
  - pngload
- - point-octree
  - pointless-lenses
  - pointless-rewrite
- - poke
  - poker
  - polh-lexicon
  - poly-rec
@@ -2955,7 +2722,6 @@ dont-distribute-packages:
  - poseidon
  - poseidon-postgis
  - postgresql-common-persistent
- - postgresql-pure
  - postgresql-simple-ltree
  - postgresql-simple-queue
  - postgresql-simple-typed
@@ -2975,17 +2741,13 @@ dont-distribute-packages:
  - ppad-secp256k1
  - pqueue-mtl
  - practice-room
- - pred-set
  - pred-trie
  - prednote-test
  - prelate
  - presto-hdbc
  - pretty-diff
- - prettychart
- - prettychart_0_3_0_1
  - preview
  - primal-memory
- - primitive-containers
  - primula-board
  - primula-bot
  - proc
@@ -2994,8 +2756,6 @@ dont-distribute-packages:
  - process-qq
  - process-streaming
  - procrastinating-structure
- - prodapi-proxy
- - prodapi-userauth
  - producer
  - product
  - prof2dot
@@ -3036,24 +2796,21 @@ dont-distribute-packages:
  - qnap-decrypt
  - qr-repa
  - qtah-cpp-qt5
+ - qtah-cpp-qt6
  - qtah-examples
  - qtah-generator
  - qtah-qt5
+ - qtah-qt6
  - quantfin
- - quantification-aeson
- - quantum-random
  - queryparser
  - queryparser-demo
  - queryparser-hive
  - queryparser-presto
  - queryparser-vertica
  - queuelike
- - quickbench
- - quickcheck-lockstep
  - quickcheck-poly
  - quickcheck-regex
  - quickcheck-relaxng
- - quickcheck-state-machine-distributed
  - quicktest
  - quipper
  - quipper-algorithms
@@ -3079,7 +2836,6 @@ dont-distribute-packages:
  - rail-compiler-editor
  - rails-session
  - rainbow-tests
- - raketka
  - rallod
  - randfile
  - random-access-file
@@ -3107,12 +2863,10 @@ dont-distribute-packages:
  - razom-text-util
  - rbr
  - rc
- - rdf4h-vocab-activitystreams
  - rdioh
  - rds-data
  - react-flux-servant
  - reactive
- - reactive-banana-sdl
  - reactive-banana-wx
  - reactive-fieldtrip
  - reactive-glut
@@ -3134,13 +2888,11 @@ dont-distribute-packages:
  - reflex-animation
  - reflex-backend-wai
  - reflex-dom-colonnade
- - reflex-dynamic-containers
  - reflex-gloss-scene
  - reflex-libtelnet
  - reflex-localize
  - reflex-localize-dom
  - reflex-monad-auth
- - reflex-potatoes
  - reform-blaze
  - reform-happstack
  - refractor
@@ -3157,22 +2909,11 @@ dont-distribute-packages:
  - regions-monadsfd
  - regions-monadstf
  - regions-mtl
- - registry-aeson
- - registry-hedgehog
- - registry-hedgehog-aeson
  - registry-messagepack
- - registry-options
  - regular-extras
  - regular-web
  - regular-xmlpickler
  - reheat
- - relational-postgresql8
- - relational-query
- - relational-query-HDBC
- - relational-query-postgresql-pure
- - relational-record
- - relational-record-examples
- - relational-schemas
  - relative-date
  - remote-json
  - remote-json-client
@@ -3189,8 +2930,8 @@ dont-distribute-packages:
  - reserve
  - resin
  - resource-pool-catchio
+ - resource-registry
  - resource-simple
- - respond
  - rest-client
  - rest-core
  - rest-example
@@ -3212,7 +2953,6 @@ dont-distribute-packages:
  - rfc-psql
  - rfc-redis
  - rfc-servant
- - rhine-bayes
  - rhythm-game-tutorial
  - rib
  - ribosome
@@ -3221,8 +2961,6 @@ dont-distribute-packages:
  - ribosome-host-test
  - ribosome-root
  - ribosome-test
- - ridley
- - ridley-extras
  - rio-process-pool
  - riot
  - ripple
@@ -3248,8 +2986,6 @@ dont-distribute-packages:
  - rose-trie
  - roshask
  - rosmsg-bin
- - rounded
- - rounded-hw
  - roundtrip-xml
  - route-generator
  - route-planning
@@ -3286,6 +3022,8 @@ dont-distribute-packages:
  - samtools-conduit
  - samtools-enumerator
  - samtools-iteratee
+ - sandwich-contexts-kubernetes
+ - sandwich-contexts-minio
  - sandwich-webdriver
  - sarsi
  - sasha
@@ -3342,13 +3080,11 @@ dont-distribute-packages:
  - selenium-server
  - semantic-source
  - semantic-version
- - semi-iso
  - semialign-extras
  - semiring
  - semiring-num
  - sensenet
  - sentence-jp
- - sentiwordnet-parser
  - seqaid
  - seqloc
  - seqloc-datafiles
@@ -3358,7 +3094,6 @@ dont-distribute-packages:
  - serv
  - serv-wai
  - servant-aeson-generics-typescript
- - servant-auth-hmac
  - servant-auth-token
  - servant-auth-token-acid
  - servant-auth-token-api
@@ -3372,12 +3107,9 @@ dont-distribute-packages:
  - servant-csharp
  - servant-db-postgresql
  - servant-ede
- - servant-ekg
  - servant-examples
  - servant-haxl-client
  - servant-js
- - servant-jsonrpc-client
- - servant-jsonrpc-server
  - servant-matrix-param
  - servant-oauth2
  - servant-oauth2-examples
@@ -3402,7 +3134,6 @@ dont-distribute-packages:
  - shady-gen
  - shady-graphics
  - shake-ats
- - shake-bindist
  - shake-minify-css
  - shakebook
  - shaker
@@ -3436,12 +3167,10 @@ dont-distribute-packages:
  - simseq
  - singletons-base_3_5
  - siphon
- - siren-json
  - sirkel
  - sitemap
  - skeleton
  - skeletons
- - sketch-frp-copilot
  - skylark-client
  - slate
  - slip32
@@ -3466,7 +3195,6 @@ dont-distribute-packages:
  - snap-elm
  - snap-extras
  - snap-utils
- - snap-web-routes
  - snaplet-actionlog
  - snaplet-auth-acid
  - snaplet-customauth
@@ -3520,15 +3248,11 @@ dont-distribute-packages:
  - speechmatics
  - spelling-suggest
  - sphero
- - sphinx-cli
  - spice
  - spike
  - splines
  - sprinkles
  - sproxy
- - sproxy-web
- - sproxy2
- - sq
  - sql-simple-mysql
  - sql-simple-pool
  - sql-simple-postgresql
@@ -3537,7 +3261,6 @@ dont-distribute-packages:
  - sqlite-simple-interpolate
  - sqlite-simple-typed
  - squeeze
- - sr-extra
  - srt-dhall
  - srt-formatting
  - srtree
@@ -3547,7 +3270,6 @@ dont-distribute-packages:
  - sssp
  - sstable
  - stable-tree
- - stack-hpc-coveralls
  - stack-network
  - stack-run-auto
  - stackage
@@ -3581,8 +3303,6 @@ dont-distribute-packages:
  - streaming-sort
  - strelka
  - strelka-wai
- - strict-containers-lens
- - strict-containers-serialise
  - strict-data
  - string-typelits
  - stripe-haskell
@@ -3615,13 +3335,11 @@ dont-distribute-packages:
  - svg2q
  - svgone
  - swapper
- - sweet-egison
  - switch
  - syb-with-class-instances-text
  - sydtest-amqp
  - sydtest-webdriver-screenshot
  - sydtest-webdriver-yesod
- - sydtest-yesod
  - sylvia
  - symantic-atom
  - symantic-http-demo
@@ -3630,17 +3348,9 @@ dont-distribute-packages:
  - symbiote
  - symmetry-operations-symbols
  - syncthing-hs
- - syntax
- - syntax-attoparsec
- - syntax-example
- - syntax-example-json
- - syntax-pretty
- - syntax-printer
  - syntaxnet-haskell
  - sys-process
- - syslog
  - systemstats
- - systranything
  - t3-client
  - ta
  - tag-stream
@@ -3658,7 +3368,6 @@ dont-distribute-packages:
  - tamarin-prover-term
  - tamarin-prover-theory
  - tar-bytestring
- - tar_0_6_4_0
  - target
  - task
  - task-distribution
@@ -3670,19 +3379,16 @@ dont-distribute-packages:
  - tasty-jenkins-xml
  - tasty-laws
  - tasty-lens
- - tasty-sugar
  - tateti-tateti
  - tbox
  - tccli
  - tdd-util
- - tdlib
  - techlab
  - telegram-bot
  - telegram-raw-api
  - telescope
  - ten-lens
  - ten-unordered-containers
- - term-rewriting
  - terminal-text
  - terrahs
  - test-sandbox-compose
@@ -3696,11 +3402,8 @@ dont-distribute-packages:
  - th-alpha
  - th-context
  - th-instances
- - th-letrec
- - th-typegraph
  - theoremquest-client
  - thimk
- - threaded
  - thumbnail-polish
  - tic-tac-toe
  - tickle
@@ -3714,18 +3417,14 @@ dont-distribute-packages:
  - timezone-unix
  - tinkoff-invest-sdk
  - tintin
- - tinytools
- - tinytools-vty
  - tip-haskell-frontend
  - tip-lib
  - titan
  - tls-extra
- - tmpl
  - tn
  - to-string-instances
  - toboggan
  - todos
- - tokstyle
  - toktok
  - tomlcheck
  - tonatona
@@ -3736,12 +3435,10 @@ dont-distribute-packages:
  - tonatona-servant
  - too-many-cells
  - top
- - topaz
  - total-map
  - toxcore
  - toxcore-c
  - toysolver
- - tpar
  - tpb
  - tracing-control
  - trajectory
@@ -3753,13 +3450,7 @@ dont-distribute-packages:
  - transient-universe
  - transient-universe-tls
  - translate-cli
- - trasa
- - trasa-client
- - trasa-extra
  - trasa-form
- - trasa-reflex
- - trasa-server
- - trasa-th
  - traversal-template
  - treemap-html-tools
  - treersec
@@ -3774,14 +3465,10 @@ dont-distribute-packages:
  - tuntap-simple
  - tup-functor
  - tuple-gen
- - tuple-hlist
- - tuple-morph
  - tuple-ops
  - turingMachine
- - twee
  - tweet-hs
  - twentefp-eventloop-graphics
- - twentefp-eventloop-trees
  - twentefp-graphs
  - twentefp-rosetree
  - twentefp-trees
@@ -3805,7 +3492,6 @@ dont-distribute-packages:
  - type-structure
  - type-sub-th
  - typecheck-plugin-nat-simple_0_1_0_11
- - typed-admin
  - typed-encoding-encoding
  - typed-gui
  - typed-streams
@@ -3836,7 +3522,6 @@ dont-distribute-packages:
  - unicoder
  - uniform-io
  - uniform-watch
- - unimap
  - uniqueness-periods
  - uniqueness-periods-vector-examples
  - uniqueness-periods-vector-filters
@@ -3858,14 +3543,12 @@ dont-distribute-packages:
  - urembed
  - uri-enumerator
  - uri-enumerator-file
- - urlpath
  - usb
  - usb-enumerator
  - usb-hid
  - usb-id-database
  - usb-iteratee
  - usb-safe
- - users-mysql-haskell
  - utf
  - util-exception
  - util-primitive-control
@@ -3876,9 +3559,7 @@ dont-distribute-packages:
  - uu-cco-hut-parsing
  - uu-cco-uu-parsinglib
  - uu-options
- - uuagc
  - uuid-crypto
- - uuid-orphans
  - uvector-algorithms
  - v4l2
  - v4l2-examples
@@ -3907,7 +3588,6 @@ dont-distribute-packages:
  - verifiable-expressions
  - verismith
  - versioning-servant
- - vflow-types
  - vformat-aeson
  - vformat-time
  - vfr-waypoints
@@ -3934,32 +3614,21 @@ dont-distribute-packages:
  - wai-middleware-cache
  - wai-middleware-cache-redis
  - wai-middleware-consul
- - wai-middleware-content-type
  - wai-middleware-rollbar
  - wai-middleware-route
- - wai-middleware-verbs
  - wai-route
  - wai-routing
- - wai-session-alt
  - wai-session-tokyocabinet
  - wai-thrift
- - wai-transformers
  - waldo
  - warp-grpc
- - warp-quic
  - warped
  - wavesurfer
  - wavy
  - weatherhs
  - web-mongrel2
- - web-routes-boomerang
- - web-routes-generics
- - web-routes-happstack
  - web-routes-hsp
- - web-routes-mtl
  - web-routes-regular
- - web-routes-th
- - web-routes-wai
  - web-routing
  - web3
  - web3-bignum
@@ -3972,15 +3641,11 @@ dont-distribute-packages:
  - webdriver-w3c
  - webify
  - webserver
- - websockets-rpc
- - websockets-simple
- - websockets-simple-extra
  - weekdaze
  - weierstrass-functions
  - weighted
  - werewolf-slack
  - wgpu-hs
- - what4
  - wheb-mongo
  - wheb-redis
  - wheb-strapped
@@ -3990,9 +3655,6 @@ dont-distribute-packages:
  - wikimusic-api-spec
  - wikimusic-ssr
  - wikipedia4epub
- - wild-bind-indicator
- - wild-bind-task-x11
- - wild-bind-x11
  - windowslive
  - winery
  - winio
@@ -4007,7 +3669,6 @@ dont-distribute-packages:
  - workflow-pure
  - workflow-types
  - wrecker
- - wrecker-ui
  - wright
  - write-buffer-stm
  - writer-cps-full
@@ -4028,7 +3689,6 @@ dont-distribute-packages:
  - wxhnotepad
  - wxturtle
  - wyvern
- - xcffib
  - xdcc
  - xdg-basedir-compliant
  - xhb-atom-cache
@@ -4054,7 +3714,6 @@ dont-distribute-packages:
  - xournal-parser
  - xournal-render
  - xournal-types
- - xrefcheck
  - xtc
  - yajl-enumerator
  - yam
@@ -4069,13 +3728,8 @@ dont-distribute-packages:
  - yam-web
  - yaml-rpc-scotty
  - yaml-rpc-snap
- - yaml-streamly
  - yarr-image-io
  - yavie
- - yaya-containers
- - yaya-hedgehog
- - yaya-quickcheck
- - yaya-unsafe
  - ycextra
  - yeamer
  - yeshql
@@ -4105,8 +3759,6 @@ dont-distribute-packages:
  - yu-launch
  - yuuko
  - zasni-gerna
- - zephyr-copilot
- - zerobin
  - zeromq3-conduit
  - zeroth
  - zeugma
