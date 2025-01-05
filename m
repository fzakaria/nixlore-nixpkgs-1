From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] haskellPackages: regenerate transitive-broken.yaml
Date: Sun, 05 Jan 2025 01:30:07 +0000
Message-ID: <371032.patch.27855fb32313@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/27855fb32313966051de851011ef86691360ea69
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    | 360 +-----------------
 .../haskell-modules/hackage-packages.nix      | 351 +----------------
 2 files changed, 12 insertions(+), 699 deletions(-)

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
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2d8b1e828519..d6d1fcc43987 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -260,7 +260,6 @@ self: {
        libraryHaskellDepends = [ AC-Angle AC-Vector base ];
        description = "Fancy type-system stuff for AC-Vector";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ACME" = callPackage
@@ -6493,7 +6492,6 @@ self: {
        ];
        description = "Finite categories and usual categorical constructions on them";
        license = lib.licenses.gpl3Plus;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "FiniteCategoriesGraphViz" = callPackage
@@ -6514,7 +6512,6 @@ self: {
        ];
        description = "Transform objects of the package FiniteCategories into graphs using GraphViz";
        license = lib.licenses.gpl3Plus;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "FiniteMap" = callPackage
@@ -10428,7 +10425,6 @@ self: {
        testHaskellDepends = [ base bytestring HUnit text ];
        description = "An XPath-generating embedded domain specific language";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "HaXml" = callPackage
@@ -10736,7 +10732,6 @@ self: {
        ];
        description = "Minimalist R5RS Scheme interpreter";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "haschoo";
      }) {};
 
@@ -10774,7 +10769,6 @@ self: {
        ];
        description = "HaskRel, Haskell as a DBMS with support for the relational algebra";
        license = lib.licenses.gpl2Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "HaskellAnalysisProgram" = callPackage
@@ -12481,7 +12475,6 @@ self: {
        ];
        description = "JuPyTer notebook parser";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "jupyter-extract";
      }) {};
 
@@ -18512,7 +18505,6 @@ self: {
        testHaskellDepends = [ base directory doctest hspec lens vector ];
        description = "quasiquoter for inline-R code";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "RollingDirectory" = callPackage
@@ -19306,7 +19298,6 @@ self: {
        ];
        description = "Scientific workflow management system";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "SciFlow-drmaa" = callPackage
@@ -21812,7 +21803,6 @@ self: {
        ];
        description = "Typing speed game";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "TypeClass";
      }) {};
 
@@ -25672,7 +25662,6 @@ self: {
        doHaddock = false;
        description = "Semigroup actions and torsors";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ad" = callPackage
@@ -28047,7 +28036,6 @@ self: {
        ];
        description = "Parallel distributed discrete event simulation module for the Aivika library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "aivika-experiment" = callPackage
@@ -28643,7 +28631,6 @@ self: {
        ];
        description = "I/O utilities and datasets for algebraic-graphs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "algebraic-prelude" = callPackage
@@ -38563,7 +38550,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "FFI API generator for several languages";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "apigen";
      }) {};
 
@@ -39811,7 +39797,6 @@ self: {
        testHaskellDepends = [ base directory process temporary ];
        description = "Arduino programming in haskell using the Copilot stream DSL";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "arena" = callPackage
@@ -43369,7 +43354,6 @@ self: {
        testHaskellDepends = [ base doctest ];
        description = "Template Haskell to automatically pass values to functions";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "autodocodec" = callPackage
@@ -43600,7 +43584,6 @@ self: {
        ];
        description = "automata";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "automaton" = callPackage
@@ -45235,6 +45218,7 @@ self: {
        ];
        description = "A type-safe and friendly Entity-Component-System (ECS) for Haskell";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
        mainProgram = "window";
      }) {};
 
@@ -45428,7 +45412,6 @@ self: {
        benchmarkHaskellDepends = [ base criterion pipes ];
        description = "Immutable disk-based B* trees";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "b9" = callPackage
@@ -45470,7 +45453,6 @@ self: {
        ];
        description = "A tool and library for building virtual machine images";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "b9c";
      }) {};
 
@@ -50443,7 +50425,6 @@ self: {
        libraryHaskellDepends = [ base binary bytestring rank1dynamic ];
        description = "A variation of Data.Dynamic.Dynamic with a Binary instance";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "binembed" = callPackage
@@ -50533,7 +50514,6 @@ self: {
        ];
        description = "Encode precise binary representations directly in types";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.raehik ];
      }) {};
 
@@ -54851,7 +54831,6 @@ self: {
        executableHaskellDepends = [ base haskgame mtl SDL ];
        description = "A simple Breakout game implementation";
        license = "GPL";
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "breakout";
      }) {};
 
@@ -57304,7 +57283,6 @@ self: {
        ];
        description = "Variable-length integer encoding";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "bytestring-class" = callPackage
@@ -58767,7 +58745,6 @@ self: {
        testHaskellDepends = [ base doctest-parallel ];
        description = "Fix for cabal files";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "cabal-fix";
      }) {};
 
@@ -61837,7 +61814,6 @@ self: {
        libraryPkgconfigDepends = [ casadi_control ];
        description = "low level bindings to casadi-control";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {casadi_control = null;};
 
   "casadi-bindings-core" = callPackage
@@ -61854,7 +61830,6 @@ self: {
        librarySystemDepends = [ casadi ];
        description = "autogenerated low level bindings to casadi";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) casadi;};
 
   "casadi-bindings-internal" = callPackage
@@ -61883,7 +61858,6 @@ self: {
        libraryPkgconfigDepends = [ casadi_ipopt_interface ];
        description = "low level bindings to casadi-ipopt_interface";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {casadi_ipopt_interface = null;};
 
   "casadi-bindings-snopt-interface" = callPackage
@@ -61900,7 +61874,6 @@ self: {
        libraryPkgconfigDepends = [ casadi_snopt_interface ];
        description = "low level bindings to casadi-snopt_interface";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {casadi_snopt_interface = null;};
 
   "cascading" = callPackage
@@ -63271,7 +63244,6 @@ self: {
        testHaskellDepends = [ base ];
        description = "Protect and control API access with cerberus";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "cerberus";
      }) {};
 
@@ -64296,7 +64268,6 @@ self: {
        testHaskellDepends = [ base doctest-parallel ];
        description = "Charting library targetting SVGs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "chart-svg_0_8_0_3" = callPackage
@@ -67870,7 +67841,6 @@ self: {
        ];
        description = "Building blocks for a GHCi-like REPL with colon-commands";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "climb-demo";
      }) {};
 
@@ -68188,7 +68158,6 @@ self: {
        doHaddock = false;
        description = "The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "cloud-seeder" = callPackage
@@ -69553,7 +69522,6 @@ self: {
        ];
        description = "GHC type-checker plugin for solving LiftT instances from codet";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "codeworld-api" = callPackage
@@ -70146,7 +70114,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Collection+JSON—Hypermedia Type Tools";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "collections" = callPackage
@@ -76242,7 +76209,6 @@ self: {
        ];
        description = "A stream DSL for writing embedded C programs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "copilot_4_2" = callPackage
@@ -76402,7 +76368,6 @@ self: {
        ];
        description = "FRP sketch programming with Copilot";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "copilot-interpreter" = callPackage
@@ -76460,7 +76425,6 @@ self: {
        ];
        description = "A Haskell-embedded DSL for monitoring hard real-time distributed systems";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "copilot-language_4_2" = callPackage
@@ -76504,7 +76468,6 @@ self: {
        ];
        description = "Libraries for the Copilot language";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "copilot-libraries_4_2" = callPackage
@@ -76589,7 +76552,6 @@ self: {
        ];
        description = "k-induction for Copilot";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "copilot-theorem_4_2" = callPackage
@@ -76657,7 +76619,6 @@ self: {
        doHaddock = false;
        description = "System for verifying the correctness of generated Copilot programs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "verify-examples";
      }) {};
 
@@ -76985,7 +76946,6 @@ self: {
        librarySystemDepends = [ rocksdb ];
        description = "Launches CoreNLP and parses the JSON output";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) rocksdb;};
 
   "corenlp-types" = callPackage
@@ -77483,7 +77443,6 @@ self: {
        testHaskellDepends = [ base hspec hspec-megaparsec megaparsec ];
        description = "Build tool for C";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "cpkg";
      }) {};
 
@@ -78792,7 +78751,6 @@ self: {
        ];
        description = "Crucible is a library for language-agnostic symbolic simulation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "crucible-llvm" = callPackage
@@ -78822,7 +78780,6 @@ self: {
        ];
        description = "Support for translating and executing LLVM code in Crucible";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "crucible-symio" = callPackage
@@ -78846,7 +78803,6 @@ self: {
        ];
        description = "An implementation of symbolic I/O primitives for Crucible";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "cruncher-types" = callPackage
@@ -78905,7 +78861,6 @@ self: {
        ];
        description = "Simple top-level library for Crucible Simulation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "crux-llvm" = callPackage
@@ -78944,7 +78899,6 @@ self: {
        ];
        description = "A verification tool for C programs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "crypt-sha512" = callPackage
@@ -81159,7 +81113,6 @@ self: {
          base criterion cursor-fuzzy-time genvalidity-criterion
        ];
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "cursor-gen" = callPackage
@@ -81684,7 +81637,6 @@ self: {
        ];
        description = "Network protocol helpers for Dahdit";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "dahdit-test" = callPackage
@@ -83020,7 +82972,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "A basic framework for effect systems based on effects represented by GADTs";
        license = lib.licenses.mpl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "data-effects-core" = callPackage
@@ -83061,7 +83012,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "Template Haskell utilities for the data-effects library";
        license = "MPL-2.0 AND BSD-3-Clause";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "data-elevator" = callPackage
@@ -86011,7 +85961,6 @@ self: {
        ];
        description = "Combinators for manipulating dependently-typed predicates";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "decimal-arithmetic" = callPackage
@@ -86535,7 +86484,6 @@ self: {
        testHaskellDepends = [ base sop-core ];
        description = "Defunctionalization helpers";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "defun-bool" = callPackage
@@ -86654,7 +86602,6 @@ self: {
        testHaskellDepends = [ AC-Vector base HUnit QuickCheck ];
        description = "Build a Delaunay triangulation of a set of points";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "delaunayNd" = callPackage
@@ -90987,7 +90934,6 @@ self: {
        ];
        description = "Recursively build, navigate, and operate on a tree of directory contents";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "readme";
      }) {};
 
@@ -91384,7 +91330,6 @@ self: {
        ];
        description = "Discord verification bot";
        license = lib.licenses.mpl20;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "discord-register-exe";
      }) {};
 
@@ -91770,7 +91715,6 @@ self: {
        testHaskellDepends = [ base tasty tasty-hunit unix ];
        description = "Like 'forkIO', but uses remote machines instead of local threads";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-fork-aws-lambda" = callPackage
@@ -91797,7 +91741,6 @@ self: {
        ];
        description = "AWS Lambda backend for distributed-fork";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process" = callPackage
@@ -91820,7 +91763,6 @@ self: {
        ];
        description = "Cloud Haskell: Erlang-style concurrency in Haskell";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-async" = callPackage
@@ -91841,7 +91783,6 @@ self: {
        ];
        description = "Cloud Haskell Async API";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-azure" = callPackage
@@ -91890,7 +91831,6 @@ self: {
        ];
        description = "The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-ekg" = callPackage
@@ -91906,7 +91846,6 @@ self: {
        ];
        description = "Collect node stats for EKG";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-execution" = callPackage
@@ -91933,7 +91872,6 @@ self: {
        ];
        description = "Execution Framework for The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-extras" = callPackage
@@ -91958,7 +91896,6 @@ self: {
        ];
        description = "Cloud Haskell Extras";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-fsm" = callPackage
@@ -91991,7 +91928,6 @@ self: {
        ];
        description = "The Cloud Haskell implementation of Erlang/OTP gen_statem";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-lifted" = callPackage
@@ -92017,7 +91953,6 @@ self: {
        ];
        description = "monad-control style typeclass and transformer instances for Process monad";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-monad-control" = callPackage
@@ -92034,7 +91969,6 @@ self: {
        ];
        description = "Orphan instances for MonadBase and MonadBaseControl";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-p2p" = callPackage
@@ -92055,7 +91989,6 @@ self: {
        executableHaskellDepends = [ base distributed-process mtl ];
        description = "Peer-to-peer node discovery for Cloud Haskell";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "jollycloud";
      }) {};
 
@@ -92087,7 +92020,6 @@ self: {
        ];
        description = "The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-registry" = callPackage
@@ -92120,7 +92052,6 @@ self: {
        ];
        description = "Cloud Haskell Extended Process Registry";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-simplelocalnet" = callPackage
@@ -92143,7 +92074,6 @@ self: {
        ];
        description = "Simple zero-configuration backend for Cloud Haskell";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-supervisor" = callPackage
@@ -92170,7 +92100,6 @@ self: {
        ];
        description = "Supervisors for The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-systest" = callPackage
@@ -92186,7 +92115,6 @@ self: {
        ];
        description = "Cloud Haskell Test Support";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-task" = callPackage
@@ -92223,7 +92151,6 @@ self: {
        ];
        description = "Task Framework for The Cloud Haskell Application Platform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-tests" = callPackage
@@ -92243,7 +92170,6 @@ self: {
        testHaskellDepends = [ base network-transport-inmemory tasty ];
        description = "Tests and test support tools for distributed-process";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distributed-process-zookeeper" = callPackage
@@ -92290,7 +92216,6 @@ self: {
        ];
        description = "Compositional, type-safe, polymorphic static values and closures";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "distribution" = callPackage
@@ -93072,7 +92997,6 @@ self: {
        ];
        description = "Helps to create experimental music from a file (or its part) and a Ukrainian text";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "dobutokO2";
      }) {};
 
@@ -93760,7 +93684,6 @@ self: {
        ];
        description = "Automatic Bibtex and fulltext of scientific articles";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "doi";
      }) {};
 
@@ -94347,7 +94270,6 @@ self: {
        testHaskellDepends = [ base doctest-parallel ];
        description = "dot language parsing and printing";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "double-conversion" = callPackage
@@ -96362,7 +96284,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Library Type Safe implementation of Dynamic Pipeline Paradigm (DPP)";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "examples";
      }) {};
 
@@ -97639,7 +97560,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "show the differences between 2 pieces of Text using the Levenshtein distance";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "effect-handlers" = callPackage
@@ -97970,7 +97890,6 @@ self: {
        benchmarkHaskellDepends = [ base criterion transformers ];
        description = "Programming language with non-linear pattern-matching against non-free data";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "egison-pattern-src" = callPackage
@@ -98013,7 +97932,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "Parser and pretty printer for Egison pattern expressions in Haskell source code";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "egison-pattern-src-th-mode" = callPackage
@@ -98036,7 +97954,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "Parser and pretty printer for Egison pattern expressions to use with TH";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "egison-quote" = callPackage
@@ -98050,7 +97967,6 @@ self: {
        ];
        description = "A quasi quotes for using Egison expression in Haskell code";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "egison-tutorial" = callPackage
@@ -98069,7 +97985,6 @@ self: {
        ];
        description = "A tutorial program for the Egison programming language";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "egison-tutorial";
      }) {};
 
@@ -98338,7 +98253,6 @@ self: {
        ];
        description = "Remote monitoring of processes";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ekg-bosun" = callPackage
@@ -98584,7 +98498,6 @@ self: {
        ];
        description = "Remote monitoring of processes";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "elasticsearch-interchange" = callPackage
@@ -99942,7 +99855,6 @@ self: {
        ];
        description = "Empirical Mode Decomposition and Hilbert-Huang Transform";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "emgm" = callPackage
@@ -102128,7 +102040,6 @@ self: {
        description = "General purpose live coding framework - PortMidi backend";
        license = lib.licenses.bsd3;
        badPlatforms = lib.platforms.darwin;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "essence-of-live-coding-gloss" = callPackage
@@ -102144,7 +102055,6 @@ self: {
        ];
        description = "General purpose live coding framework - Gloss backend";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.turion ];
      }) {};
 
@@ -102164,7 +102074,6 @@ self: {
        ];
        description = "General purpose live coding framework - Gloss example";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "essence-of-live-coding-gloss-example";
      }) {};
 
@@ -102181,7 +102090,6 @@ self: {
        ];
        description = "General purpose live coding framework - pulse backend";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.turion ];
      }) {};
 
@@ -102201,7 +102109,6 @@ self: {
        ];
        description = "General purpose live coding framework - pulse backend example";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "essence-of-live-coding-pulse-example";
      }) {};
 
@@ -102219,7 +102126,6 @@ self: {
        ];
        description = "General purpose live coding framework - QuickCheck integration";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.turion ];
      }) {};
 
@@ -102232,7 +102138,6 @@ self: {
        libraryHaskellDepends = [ base essence-of-live-coding vivid ];
        description = "General purpose live coding framework - vivid backend";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "essence-of-live-coding-warp" = callPackage
@@ -102251,7 +102156,6 @@ self: {
        ];
        description = "General purpose live coding framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.turion ];
      }) {};
 
@@ -102283,7 +102187,6 @@ self: {
        ];
        description = "Tool for managing probability estimation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "estreps" = callPackage
@@ -102761,7 +102664,6 @@ self: {
        description = "Bridge for working with evdev and streamly";
        license = lib.licenses.bsd3;
        platforms = lib.platforms.linux;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "eve" = callPackage
@@ -103128,7 +103030,6 @@ self: {
        ];
        description = "A different take on an IO system. Based on Amanda's IO loop, this eventloop takes a function that maps input events to output events. It can easily be extended by modules that represent IO devices or join multiple modules together.";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "eventsource-api" = callPackage
@@ -105589,7 +105490,6 @@ self: {
        ];
        description = "Minimal library for music generation and notation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fadno-braids" = callPackage
@@ -105935,7 +105835,6 @@ self: {
        ];
        description = "A fun falling blocks game";
        license = "GPL";
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "fallingblocks";
      }) {};
 
@@ -106422,7 +106321,6 @@ self: {
        benchmarkHaskellDepends = [ base bytestring ];
        description = "A fast, but bare bones, bytestring parser combinators library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fastpbkdf2" = callPackage
@@ -107435,7 +107333,6 @@ self: {
        ];
        description = "CI service around gipeda";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "feed-gipeda";
      }) {};
 
@@ -107959,7 +107856,6 @@ self: {
        ];
        description = "Automatic C++ binding generation";
        license = lib.licenses.bsd2;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fficxx-runtime" = callPackage
@@ -108723,7 +108619,6 @@ self: {
        ];
        description = "A shared set of abstractions and types for representing filessytem data";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "filesystem-conduit" = callPackage
@@ -109072,7 +108967,6 @@ self: {
        ];
        description = "A better, more type-safe Enum";
        license = lib.licenses.gpl3Plus;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "finitary-derive" = callPackage
@@ -109117,7 +109011,6 @@ self: {
        ];
        description = "Prisms and Isos between finitary types";
        license = lib.licenses.gpl3Plus;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "finite" = callPackage
@@ -112156,7 +112049,6 @@ self: {
        ];
        description = "A statically typed, functional programming language";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "formal";
      }) {};
 
@@ -112280,7 +112172,6 @@ self: {
        ];
        description = "A statically typed, functional programming language";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "forml";
      }) {};
 
@@ -112477,7 +112368,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Common functions and utils for fortran-src";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "fortran-src-extras";
      }) {};
 
@@ -114637,7 +114527,6 @@ self: {
        ];
        description = "Abstract interface for the file system";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "fs-events" = callPackage
@@ -115354,7 +115243,6 @@ self: {
        libraryHaskellDepends = [ base HList ];
        description = "Combinators that allow for a more functional/monadic style of Arrow programming";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "functional-kmp" = callPackage
@@ -115691,7 +115579,6 @@ self: {
        benchmarkHaskellDepends = [ base criterion hscolour ipprint ];
        description = "funnyPrint function to colorize GHCi output";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "funpat" = callPackage
@@ -116512,7 +116399,6 @@ self: {
        ];
        description = "Global Password Prehash Protocol";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "g4ip" = callPackage
@@ -119223,7 +119109,6 @@ self: {
        ];
        description = "GenValidity support for URI";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "genvalidity-path" = callPackage
@@ -122259,7 +122144,6 @@ self: {
        libraryHaskellDepends = [ base hscolour ipprint ];
        description = "colored pretty-printing within ghci";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ghci-websockets" = callPackage
@@ -125893,7 +125777,6 @@ self: {
        testToolDepends = [ markdown-unlit ];
        description = "GitHub Actions workflow commands";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "githud" = callPackage
@@ -127167,7 +127050,6 @@ self: {
        ];
        description = "Comprehensive GLPK linear programming bindings";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "glpk-hs-example";
      }) {inherit (pkgs) glpk;};
 
@@ -127274,7 +127156,6 @@ self: {
        ];
        description = "Attempts to fix your syntax erroring Lua files";
        license = lib.licenses.lgpl21Plus;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "glualint";
      }) {};
 
@@ -127773,7 +127654,6 @@ self: {
        testHaskellDepends = [ base bytestring cereal QuickCheck safe ];
        description = "Time Series Compression";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "goatee" = callPackage
@@ -130164,7 +130044,6 @@ self: {
        ];
        description = "Bindings to the Google Geocoding API (formerly Maps Geocoding API)";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "google-oauth2" = callPackage
@@ -132451,7 +132330,6 @@ self: {
        benchmarkHaskellDepends = [ base bytestring criterion hmatrix ];
        description = "Practical Deep Learning in Haskell";
        license = lib.licenses.bsd2;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "greplicate" = callPackage
@@ -132492,7 +132370,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Haskell binding for Gremlin graph query language";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "greskell-core" = callPackage
@@ -132538,7 +132415,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Haskell client for Gremlin Server using WebSocket serializer";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "grfn" = callPackage
@@ -133355,7 +133231,6 @@ self: {
        ];
        description = "Implementation of the pure part of the gRPC spec";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "gruff" = callPackage
@@ -134135,7 +134010,6 @@ self: {
        ];
        description = "Various tools for reversing and using assets from Golden Time: Vivid Memories";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "gtvm-hs";
      }) {};
 
@@ -134212,7 +134086,6 @@ self: {
        libraryHaskellDepends = [ base HList ];
        description = "Generate simple combinators given their type";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "guid" = callPackage
@@ -134510,7 +134383,6 @@ self: {
        ];
        description = "QUIC";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "h3spec";
      }) {};
 
@@ -137692,7 +137564,6 @@ self: {
        ];
        description = "Physics on generalized coordinate systems using Hamiltonian Mechanics and AD";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hamilton-examples";
      }) {};
 
@@ -138808,7 +138679,6 @@ self: {
        ];
        description = "Support for static URL routing with overlap detection for Happstack";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "happstack-util" = callPackage
@@ -139346,7 +139216,6 @@ self: {
        testHaskellDepends = [ base doctest-parallel prettyprinter ];
        description = "numhask shim for harpie";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "harpy" = callPackage
@@ -140345,7 +140214,6 @@ self: {
        ];
        description = "A breakout game written in Yampa using SDL";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "haskanoid";
      }) {};
 
@@ -143387,7 +143255,6 @@ self: {
        libraryHaskellDepends = [ base containers haskell98 SDL SDL-ttf ];
        description = "Haskell game library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "haskheap" = callPackage
@@ -143631,7 +143498,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "P2P library for Bitcoin and Bitcoin Cash";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "haskoin-protocol" = callPackage
@@ -144800,7 +144666,6 @@ self: {
        testHaskellDepends = [ foldl hasql rebase tasty tasty-hunit ];
        description = "A declarative abstraction over PostgreSQL Cursor";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-cursor-transaction" = callPackage
@@ -145305,7 +145170,6 @@ self: {
        ];
        description = "Stream Hasql queries with Conduit";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-streams-core" = callPackage
@@ -145317,7 +145181,6 @@ self: {
        libraryHaskellDepends = [ base hasql hasql-transaction-io ];
        description = "Stream Hasql queries";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-streams-example" = callPackage
@@ -145342,7 +145205,6 @@ self: {
        ];
        description = "An example program that shows how to use Hasql streams with Rel8";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hasql-streaming";
      }) {};
 
@@ -145360,7 +145222,6 @@ self: {
        ];
        description = "Stream Hasql queries with Pipes";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-streams-streaming" = callPackage
@@ -145377,7 +145238,6 @@ self: {
        ];
        description = "Stream Hasql queries with Streaming";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-streams-streamly" = callPackage
@@ -145394,7 +145254,6 @@ self: {
        ];
        description = "Stream Hasql queries with Streamly";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasql-th" = callPackage
@@ -145521,7 +145380,6 @@ self: {
        ];
        description = "composable SQL generation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hasqly-mysql" = callPackage
@@ -145537,7 +145395,6 @@ self: {
        ];
        description = "composable SQL generation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hastache" = callPackage
@@ -148335,7 +148192,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "higher-order algebraic effects done right";
        license = lib.licenses.mpl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "heftia-effects" = callPackage
@@ -151176,7 +151032,6 @@ self: {
        ];
        description = "Generate scaffold for cabal project";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hi";
      }) {};
 
@@ -153541,7 +153396,6 @@ self: {
        ];
        description = "Web API server for the hledger accounting tool";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hledger-api";
      }) {};
 
@@ -154270,7 +154124,6 @@ self: {
        ];
        description = "High-level Redis Database";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hlrdb-core" = callPackage
@@ -156251,7 +156104,6 @@ self: {
        ];
        description = "hoauth2 demo application";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hoauth2-demo";
      }) {};
 
@@ -156294,7 +156146,6 @@ self: {
        executableHaskellDepends = [ base ];
        description = "tutorial for hoauth2-providers module";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hoauth2-providers-tutorial";
      }) {};
 
@@ -156890,7 +156741,6 @@ self: {
        libraryHaskellDepends = [ base OneTuple Only single-tuple ];
        description = "Homotuple, all whose elements are the same type";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "homplexity" = callPackage
@@ -158013,7 +157863,6 @@ self: {
          posix-escape text time typed-process unliftio unordered-containers
        ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hotel";
      }) {};
 
@@ -159279,7 +159128,6 @@ self: {
        ];
        description = "HQuantLib is a port of essencial parts of QuantLib to Haskell";
        license = lib.licenses.lgpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "mctest";
      }) {};
 
@@ -160130,7 +159978,6 @@ self: {
        ];
        description = "[synopsis]";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-exporter-handle" = callPackage
@@ -160303,7 +160150,6 @@ self: {
          tasty tasty-hunit text
        ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-instrumentation-wai" = callPackage
@@ -160430,7 +160276,6 @@ self: {
        ];
        description = "OpenTelemetry SDK for use in applications";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-utils-exceptions" = callPackage
@@ -160446,7 +160291,6 @@ self: {
        ];
        testHaskellDepends = [ base ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "hs-opentelemetry-vendor-honeycomb" = callPackage
@@ -162405,7 +162249,6 @@ self: {
        ];
        description = "sendxmpp clone, sending XMPP messages via CLI";
        license = lib.licenses.agpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "hsendxmpp";
      }) {};
 
@@ -166164,7 +166007,6 @@ self: {
        libraryHaskellDepends = [ base htmx lucid2 text ];
        description = "Use htmx with lucid";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "htmx-servant" = callPackage
@@ -166178,7 +166020,6 @@ self: {
        ];
        description = "Use htmx with servant";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "htn" = callPackage
@@ -167057,7 +166898,6 @@ self: {
        doHaddock = false;
        description = "Perform HTTP Requests";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "http-exchange-instantiations" = callPackage
@@ -167081,7 +166921,6 @@ self: {
        doHaddock = false;
        description = "Instantiations of http-exchange";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "http-grammar" = callPackage
@@ -167872,7 +167711,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "HTTP/3 library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "httpd-shed" = callPackage
@@ -171591,7 +171429,6 @@ self: {
        ];
        description = "Haskell interval types. Bounds checking.";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "i18n" = callPackage
@@ -176804,7 +176641,6 @@ self: {
        libraryHaskellDepends = [ base HList invertible ];
        description = "invertible functions and instances for HList";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "invertible-hxt" = callPackage
@@ -177492,7 +177328,6 @@ self: {
        libraryHaskellDepends = [ base haskell-src sr-extra ];
        description = "Tiny helper for pretty-printing values in ghci console";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "iproute" = callPackage
@@ -180260,7 +180095,6 @@ self: {
        testHaskellDepends = [ base random resourcet time ];
        description = "Job queue";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "jobqueue" = callPackage
@@ -180626,7 +180460,6 @@ self: {
        ];
        description = "Tiny markdown notebook";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "jot";
      }) {};
 
@@ -181184,7 +181017,6 @@ self: {
        ];
        description = "Automatic type declaration for JSON input data";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "json-autotype";
      }) {};
 
@@ -181728,7 +181560,6 @@ self: {
        testHaskellDepends = [ base containers elm-syntax json-spec text ];
        description = "Elm code generate for `json-spec`";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "json-spec-elm-servant" = callPackage
@@ -181753,7 +181584,6 @@ self: {
        ];
        description = "Generated elm code for servant APIs";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "json-spec-openapi" = callPackage
@@ -181773,7 +181603,6 @@ self: {
        ];
        description = "json-spec-openapi";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "json-state" = callPackage
@@ -181960,7 +181789,6 @@ self: {
        ];
        description = "Tokenize JSON";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "json-tools" = callPackage
@@ -185285,7 +185113,6 @@ self: {
        ];
        description = "Type-level rationals. Like KnownNat, but for rationals.";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "kindly-functors" = callPackage
@@ -186274,7 +186101,6 @@ self: {
        ];
        description = "Key/Value Indexed Table container and formatting library";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "kyotocabinet" = callPackage
@@ -189839,7 +189665,6 @@ self: {
        ];
        description = "A prototypical 2d platform game";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "layers";
      }) {};
 
@@ -195614,7 +195439,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "List-like operations for tuples";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "list-witnesses" = callPackage
@@ -195631,7 +195455,6 @@ self: {
        ];
        description = "Witnesses for working with type-level lists";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "list-zip-def" = callPackage
@@ -196533,7 +196356,6 @@ self: {
        ];
        description = "LLVM bitcode parsing library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "llvm-disasm";
      }) {};
 
@@ -197641,7 +197463,6 @@ self: {
        ];
        description = "Framework for propositional and first order logic, theorem proving";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "logical-constraints" = callPackage
@@ -198103,7 +197924,6 @@ self: {
        description = "Fast Brute-force search using parallelism";
        license = lib.licenses.mit;
        badPlatforms = [ "aarch64-linux" ];
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "longshot";
      }) {};
 
@@ -198125,7 +197945,6 @@ self: {
        ];
        description = "A simple text parser with decent errors";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "looksee-trip" = callPackage
@@ -198510,7 +198329,6 @@ self: {
        ];
        description = "An EDSL for diagrams based based on linear constraints";
        license = lib.licenses.agpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "lp-diagrams-svg" = callPackage
@@ -199428,7 +199246,6 @@ self: {
        ];
        description = "Purely FunctionaL User Interface";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "luis-client" = callPackage
@@ -200614,7 +200431,6 @@ self: {
        ];
        description = "A web framework that integrates Servant, RIO, EKG, fast-logger, wai-cli…";
        license = lib.licenses.publicDomain;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "magico" = callPackage
@@ -202096,7 +201912,6 @@ self: {
        ];
        description = "Abstraction for HTML-embedded content";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "markup-parse" = callPackage
@@ -202314,7 +202129,6 @@ self: {
        ];
        description = "Markup language preprocessor for Haskell";
        license = lib.licenses.gpl2Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "marxup";
      }) {};
 
@@ -205814,7 +205628,6 @@ self: {
        ];
        description = "a minimalistic DNS-authoritative server";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "microdns";
      }) {};
 
@@ -206894,7 +206707,6 @@ self: {
        testHaskellDepends = [ base hspec primes ];
        description = "Template Haskell Implementation of Egison Pattern Matching";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "cdcl";
      }) {};
 
@@ -208326,7 +208138,6 @@ self: {
        ];
        description = "Modifies the amplitudes of the sounds representations created by mmsyn7ukr-array and mmsyn7ukr packages";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "mmsyn7l";
      }) {};
 
@@ -208383,7 +208194,6 @@ self: {
        ];
        description = "A simple reduced basic interface to some SoX functionality or to produce a voice that can be used by dobutokO2 and other similar packages";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "mmsyn7ukr-common" = callPackage
@@ -209048,7 +208858,6 @@ self: {
        testHaskellDepends = [ base moffy-samples moffy-samples-gtk3-run ];
        description = "Sample executables of moffy - GTK3 version";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "moffy_samples_gtk3";
      }) {};
 
@@ -209074,7 +208883,6 @@ self: {
        ];
        description = "Package to run moffy samples - GTK3 version";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) gtk3;};
 
   "moffy-samples-gtk4" = callPackage
@@ -209092,7 +208900,6 @@ self: {
        testHaskellDepends = [ base ];
        description = "Sample executables of moffy - GTK4 version";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "moffy_samples_gtk4";
      }) {};
 
@@ -209119,7 +208926,6 @@ self: {
        ];
        description = "Package to run moffy samples - Gtk4 version";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) gtk4;};
 
   "mohws" = callPackage
@@ -210048,7 +209854,6 @@ self: {
        ];
        description = "An extensible and type-safe wrapper around EKG metrics";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "monad-mock" = callPackage
@@ -211854,7 +211659,6 @@ self: {
        ];
        description = "A web service framework for Haskell, similar in purpose to dropwizard";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "more-containers" = callPackage
@@ -212098,7 +211902,6 @@ self: {
        ];
        description = "A multi-lingual, typed, workflow language";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "morloc";
      }) {};
 
@@ -212151,7 +211954,6 @@ self: {
        ];
        description = "Morpheus GraphQL";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "morpheus-graphql-app" = callPackage
@@ -215790,7 +215592,6 @@ self: {
        libraryHaskellDepends = [ async base foldl mvc ];
        description = "Concurrent and combinable updates";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.Gabriella439 ];
      }) {};
 
@@ -216297,7 +216098,6 @@ self: {
        ];
        description = "Adds a interface like mysql-simple to mysql-haskell";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "mysql-haskell-openssl" = callPackage
@@ -216470,7 +216270,6 @@ self: {
        ];
        description = "Web application to view and kill MySQL queries";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "mywatch";
      }) {};
 
@@ -216924,7 +216723,6 @@ self: {
        ];
        description = "A parameterized named text type and associated functionality";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "namelist" = callPackage
@@ -218245,7 +218043,6 @@ self: {
        testToolDepends = [ doctest-discover hspec-discover ];
        description = "A graph database middleware to maintain a time-varying graph";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "net-spider-cli" = callPackage
@@ -218267,7 +218064,6 @@ self: {
        testToolDepends = [ doctest-discover hspec-discover ];
        description = "CLI option parsers for NetSpider objects";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "net-spider-pangraph" = callPackage
@@ -218310,7 +218106,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "NetSpider data model and utility for RPL networks";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "net-spider-rpl-cli" = callPackage
@@ -218338,7 +218133,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "CLI executable of NetSpider.RPL.";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "net-spider-rpl-cli";
      }) {};
 
@@ -219776,7 +219570,6 @@ self: {
        ];
        description = "In-memory instantiation of Network.Transport";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "network-transport-tcp" = callPackage
@@ -219935,7 +219728,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "FromJSON and ToJSON Instances for Network.URI";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "network-uri-lenses" = callPackage
@@ -220071,7 +219863,6 @@ self: {
        benchmarkHaskellDepends = [ base criterion ];
        description = "Neural Networks in native Haskell";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "neural-network-base" = callPackage
@@ -223570,7 +223361,6 @@ self: {
        testHaskellDepends = [ base doctest ];
        description = "See readme.md";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "numhask-prelude" = callPackage
@@ -227078,7 +226868,6 @@ self: {
        ];
        description = "GHC plugin for open telemetry";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "opentelemetry-wai" = callPackage
@@ -227856,7 +227645,6 @@ self: {
        ];
        description = "Command-line arguments parsing for Hasql";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "optimal-blocks" = callPackage
@@ -229360,7 +229148,6 @@ self: {
        ];
        description = "External sorting package based on Conduit";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "SortLines";
      }) {};
 
@@ -229385,7 +229172,6 @@ self: {
        ];
        description = "A purely functional E-Graph library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "overhang" = callPackage
@@ -232052,7 +231838,6 @@ self: {
        ];
        description = "The Haskell library and examples for the kids programming robot paprika";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "par-dual" = callPackage
@@ -235331,7 +235116,6 @@ self: {
        ];
        description = "Create beautiful diagrams just by typing mathematical notation in plain text";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "penrose";
      }) {};
 
@@ -235494,7 +235278,6 @@ self: {
        benchmarkHaskellDepends = [ base ];
        description = "Performance methods and monad";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "perf-explore";
      }) {};
 
@@ -235941,7 +235724,6 @@ self: {
        testHaskellDepends = [ base quickcheck-simple ];
        description = "Binding between SQL database values and haskell records";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "persistable-types-HDBC-pg" = callPackage
@@ -235962,7 +235744,6 @@ self: {
        ];
        description = "HDBC and Relational-Record instances of PostgreSQL extended types";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "persistent" = callPackage
@@ -236408,7 +236189,6 @@ self: {
        ];
        description = "A pure haskell backend for the persistent library using MySQL database server";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "persistent-mysql-haskell-example";
      }) {};
 
@@ -236442,7 +236222,6 @@ self: {
        ];
        description = "A pure haskell backend for the persistent library using MySQL database server";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "persistent-mysql-pure-example";
      }) {};
 
@@ -236664,7 +236443,6 @@ self: {
        ];
        description = "relational-record on persisten backends";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "persistent-spatial" = callPackage
@@ -238997,7 +238775,6 @@ self: {
        ];
        description = "icmp echo requests";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ping-parser-attoparsec" = callPackage
@@ -240992,7 +240769,6 @@ self: {
        ];
        description = "Library to glue together playlists and http-client";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "plegg" = callPackage
@@ -241666,7 +241442,6 @@ self: {
        testToolDepends = [ markdown-unlit ];
        description = "Point octree, with bounding boxes";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "pointed" = callPackage
@@ -241869,7 +241644,6 @@ self: {
        ];
        description = "Discord verification bot";
        license = lib.licenses.mpl20;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "poke-exe";
      }) {};
 
@@ -244911,7 +244685,6 @@ self: {
        ];
        description = "pure Haskell PostgreSQL driver";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "postgresql-query" = callPackage
@@ -246312,7 +246085,6 @@ self: {
        libraryHaskellDepends = [ base hashable hashtables HSet ];
        description = "Simple cached predicates";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "pred-trie" = callPackage
@@ -247221,7 +246993,6 @@ self: {
        testHaskellDepends = [ base doctest-parallel ];
        description = "Pretty print charts from ghci";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "prettychart_0_3_0_1" = callPackage
@@ -247767,7 +247538,6 @@ self: {
        ];
        description = "containers backed by arrays";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "primitive-convenience" = callPackage
@@ -248855,7 +248625,6 @@ self: {
        ];
        description = "write an HTTP proxy with prodapi counters";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "prodapi-userauth" = callPackage
@@ -248874,7 +248643,6 @@ self: {
        ];
        description = "a base lib for performing user-authentication in prodapi services";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "producer" = callPackage
@@ -253086,6 +252854,7 @@ self: {
        libraryHaskellDepends = [ base process qtah-generator ];
        description = "Qt bindings for Haskell - C++ library";
        license = lib.licenses.lgpl3Only;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "qtah-examples" = callPackage
@@ -253170,6 +252939,7 @@ self: {
        testHaskellDepends = [ base hoppy-runtime HUnit ];
        description = "Qt bindings for Haskell";
        license = lib.licenses.lgpl3Only;
+       hydraPlatforms = lib.platforms.none;
      }) {qtah = null;};
 
   "quaalude" = callPackage
@@ -253303,7 +253073,6 @@ self: {
        ];
        description = "Rage against the quantification - integration with Aeson";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "quantities" = callPackage
@@ -253375,7 +253144,6 @@ self: {
        testHaskellDepends = [ base hspec QuickCheck ];
        description = "Retrieve, store and manage real quantum random data";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "qrand";
      }) {};
 
@@ -253749,7 +253517,6 @@ self: {
        testHaskellDepends = [ base ];
        description = "quick & easy benchmarking of command-line programs";
        license = "GPL";
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "quickbench";
      }) {};
 
@@ -253994,7 +253761,6 @@ self: {
        ];
        description = "Library for lockstep-style testing with 'quickcheck-dynamic'";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "quickcheck-monoid-subclasses" = callPackage
@@ -254257,7 +254023,6 @@ self: {
        ];
        description = "Test monadic programs using state machine based models";
        license = lib.licenses.bsd2;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "quickcheck-string-random" = callPackage
@@ -255428,7 +255193,6 @@ self: {
        testHaskellDepends = [ base hspec QuickCheck ];
        description = "distributed-process node";
        license = lib.licenses.publicDomain;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "raketka";
      }) {};
 
@@ -257086,7 +256850,6 @@ self: {
        libraryHaskellDepends = [ base rdf4h text ];
        description = "The ActivityStreams 2 RDF vocabulary for rdf4h";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "rdioh" = callPackage
@@ -257480,7 +257243,6 @@ self: {
        ];
        description = "Reactive Banana bindings for SDL";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "reactive-banana-sdl2" = callPackage
@@ -259748,7 +259510,6 @@ self: {
        ];
        description = "various dynamic containers for Reflex";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "reflex-external-ref" = callPackage
@@ -260030,7 +259791,6 @@ self: {
          reflex reflex-test-host relude semialign some text these
        ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "reflex-process" = callPackage
@@ -261210,7 +260970,6 @@ self: {
        ];
        description = "Aeson encoders / decoders";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "registry-hedgehog" = callPackage
@@ -261236,7 +260995,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "utilities to work with Hedgehog generators and `registry`";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "registry-hedgehog-aeson" = callPackage
@@ -261264,7 +261022,6 @@ self: {
        testToolDepends = [ tasty-discover ];
        description = "Hedgehog generators for Aeson";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "registry-messagepack" = callPackage
@@ -261311,7 +261068,6 @@ self: {
        ];
        description = "application options parsing";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "regress" = callPackage
@@ -261602,7 +261358,6 @@ self: {
        ];
        description = "PostgreSQL v8.x driver for haskell-relational-record";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-query" = callPackage
@@ -261628,7 +261383,6 @@ self: {
        ];
        description = "Typeful, Modular, Relational, algebraic query engine";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-query-HDBC" = callPackage
@@ -261653,7 +261407,6 @@ self: {
        ];
        description = "HDBC instance of relational-query and typed query interface for HDBC";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-query-postgresql-pure" = callPackage
@@ -261680,7 +261433,6 @@ self: {
        ];
        description = "The connector of relational-record and postgresql-pure";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-record" = callPackage
@@ -261698,7 +261450,6 @@ self: {
        ];
        description = "Meta package of Relational Record";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-record-examples" = callPackage
@@ -261722,7 +261473,6 @@ self: {
        ];
        description = "Examples of Haskell Relationa Record";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relational-schemas" = callPackage
@@ -261739,7 +261489,6 @@ self: {
        ];
        description = "RDBMSs' schema templates for relational-query";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "relative-date" = callPackage
@@ -263345,6 +263094,7 @@ self: {
        ];
        description = "Track allocated resources";
        license = lib.licenses.asl20;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "resource-simple" = callPackage
@@ -263462,7 +263212,6 @@ self: {
        ];
        description = "process and route HTTP requests and generate responses on top of WAI";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "example";
      }) {};
 
@@ -264572,7 +264321,6 @@ self: {
        ];
        description = "monad-bayes backend for Rhine";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "rhine-bayes-gloss";
      }) {};
 
@@ -265000,7 +264748,6 @@ self: {
        ];
        description = "Quick metrics to grow your app strong";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "ridley-extras" = callPackage
@@ -265018,7 +264765,6 @@ self: {
        testHaskellDepends = [ base ];
        description = "Handy metrics that don't belong to ridley";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "riemann" = callPackage
@@ -266688,7 +266434,6 @@ self: {
        testHaskellDepends = [ base long-double ];
        description = "Correctly-rounded arbitrary-precision floating-point arithmetic";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) gmp; inherit (pkgs) mpfr;};
 
   "rounded-hw" = callPackage
@@ -266712,7 +266457,6 @@ self: {
        ];
        description = "Directed rounding for built-in floating types";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "rounding" = callPackage
@@ -269336,6 +269080,7 @@ self: {
        ];
        description = "Sandwich test contexts for Kubernetes";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sandwich-contexts-minio" = callPackage
@@ -269356,6 +269101,7 @@ self: {
        ];
        description = "Sandwich test contexts for MinIO";
        license = lib.licenses.bsd3;
+       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sandwich-hedgehog" = callPackage
@@ -272963,7 +272709,6 @@ self: {
        ];
        description = "Weakened partial isomorphisms, reversible computations";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "semialign" = callPackage
@@ -273416,7 +273161,6 @@ self: {
        ];
        description = "Parser for the SentiWordNet tab-separated file";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sentry" = callPackage
@@ -274384,7 +274128,6 @@ self: {
        ];
        description = "Authentication via HMAC";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "example";
      }) {};
 
@@ -275055,7 +274798,6 @@ self: {
        ];
        description = "Helpers for using ekg with servant";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "servant-elm" = callPackage
@@ -275546,7 +275288,6 @@ self: {
        ];
        description = "Generate JSON-RPC servant clients";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "servant-jsonrpc-server" = callPackage
@@ -275562,7 +275303,6 @@ self: {
        ];
        description = "JSON-RPC servant servers";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "servant-kotlin" = callPackage
@@ -278543,7 +278283,6 @@ self: {
        ];
        description = "Rules for binary distributions";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "shake-c" = callPackage
@@ -282580,7 +282319,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "Siren Tools for Haskell";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sirkel" = callPackage
@@ -283068,7 +282806,6 @@ self: {
        ];
        description = "Sketch programming with Copilot";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "skew-list" = callPackage
@@ -285482,7 +285219,6 @@ self: {
        ];
        description = "Type safe URLs for Snap";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "snaplet-acid-state" = callPackage
@@ -288611,7 +288347,6 @@ self: {
        executableHaskellDepends = [ base sphinx ];
        description = "Sphinx CLI and demo of Haskell Sphinx library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "sphinx-cli";
      }) {};
 
@@ -289308,7 +289043,6 @@ self: {
        ];
        description = "Web interface to sproxy database";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "sproxy-web";
      }) {};
 
@@ -289335,7 +289069,6 @@ self: {
        ];
        description = "Secure HTTP proxy for authenticating users via OAuth2";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "sproxy2";
      }) {};
 
@@ -289419,7 +289152,6 @@ self: {
        ];
        description = "High-level SQLite client";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "sqel" = callPackage
@@ -289910,7 +289642,6 @@ self: {
        ];
        description = "Module limbo";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "srcinst" = callPackage
@@ -290668,7 +290399,6 @@ self: {
        ];
        description = "Initial project template from stack";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "shc";
      }) {};
 
@@ -294859,7 +294589,6 @@ self: {
        libraryHaskellDepends = [ base hashable lens strict-containers ];
        description = "Strict containers - Lens instances";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "strict-containers-serialise" = callPackage
@@ -294877,7 +294606,6 @@ self: {
        ];
        description = "Strict containers - Serialise instances";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "strict-data" = callPackage
@@ -298105,7 +297833,6 @@ self: {
        benchmarkHaskellDepends = [ base criterion ];
        description = "Shallow embedding implementation of non-linear pattern matching";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "swf" = callPackage
@@ -298796,7 +298523,6 @@ self: {
        testToolDepends = [ sydtest-discover ];
        description = "A yesod companion library for sydtest";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "syfco" = callPackage
@@ -299581,7 +299307,6 @@ self: {
        ];
        description = "Reversible parsing and pretty-printing";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "syntax-attoparsec" = callPackage
@@ -299597,7 +299322,6 @@ self: {
        ];
        description = "Syntax instances for Attoparsec";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "syntax-example" = callPackage
@@ -299616,7 +299340,6 @@ self: {
        ];
        description = "Example application using syntax, a library for abstract syntax descriptions";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "syntax-example";
      }) {};
 
@@ -299636,7 +299359,6 @@ self: {
        ];
        description = "Example JSON parser/pretty-printer";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "syntax-example-json";
      }) {};
 
@@ -299652,7 +299374,6 @@ self: {
        ];
        description = "Syntax instance for pretty, the pretty printing library";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "syntax-printer" = callPackage
@@ -299669,7 +299390,6 @@ self: {
        ];
        description = "Text and ByteString printers for 'syntax'";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "syntax-trees" = callPackage
@@ -299992,7 +299712,6 @@ self: {
        testHaskellDepends = [ base byteslice primitive ];
        description = "Decode RFC 3164 and RFC 5424 syslog message formats";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "system-argv0" = callPackage
@@ -300418,7 +300137,6 @@ self: {
        ];
        description = "Let you put anything in the system tray";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "systranything";
      }) {};
 
@@ -303134,7 +302852,6 @@ self: {
        doHaddock = false;
        description = "Tests defined by Search Using Golden Answer References";
        license = lib.licenses.isc;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tasty-tap" = callPackage
@@ -303560,7 +303277,6 @@ self: {
        testSystemDepends = [ tdlib ];
        description = "complete binding to the Telegram Database Library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {inherit (pkgs) tdlib;};
 
   "tdlib-gen" = callPackage
@@ -305002,7 +304718,6 @@ self: {
        testHaskellDepends = [ base containers HUnit QuickCheck ];
        description = "Term Rewriting Library";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "termbox" = callPackage
@@ -307974,7 +307689,6 @@ self: {
        ];
        description = "Implicit (recursive) let insertion";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "th-lift" = callPackage
@@ -308215,7 +307929,6 @@ self: {
        ];
        description = "Graph of the subtype relation";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "th-utilities" = callPackage
@@ -308686,7 +308399,6 @@ self: {
        ];
        description = "Manage concurrently operating threads without having to spark them";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "threadmanager" = callPackage
@@ -310738,7 +310450,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "tinytools is a monospace unicode diagram editor";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tinytools-vty" = callPackage
@@ -310778,7 +310489,6 @@ self: {
        ];
        description = "tinytools-vty is a terminal based monospace unicode diagram editing tool";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "tinytools";
      }) {};
 
@@ -311474,7 +311184,6 @@ self: {
        ];
        description = "simple executable for templating";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "tmpl";
      }) {};
 
@@ -311854,7 +311563,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "TokTok C code style checker";
        license = lib.licenses.gpl3Only;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "toktok" = callPackage
@@ -312403,7 +312111,6 @@ self: {
        ];
        description = "Extensible records library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tophat" = callPackage
@@ -312769,7 +312476,6 @@ self: {
        ];
        description = "simple, parallel job scheduling";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "tpar";
      }) {};
 
@@ -313659,7 +313365,6 @@ self: {
        testHaskellDepends = [ base doctest ];
        description = "Type Safe Web Routing";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-client" = callPackage
@@ -313676,7 +313381,6 @@ self: {
        ];
        description = "Type safe http requests";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-extra" = callPackage
@@ -313694,7 +313398,6 @@ self: {
        ];
        description = "Extra functions for trasa";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-form" = callPackage
@@ -313730,7 +313433,6 @@ self: {
        ];
        description = "Reactive Type Safe Routing";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-server" = callPackage
@@ -313747,7 +313449,6 @@ self: {
        ];
        description = "Type safe web server";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "trasa-th" = callPackage
@@ -313764,7 +313465,6 @@ self: {
        testHaskellDepends = [ base trasa ];
        description = "Template Haskell to generate trasa routes";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "traversal-template" = callPackage
@@ -315457,7 +315157,6 @@ self: {
        libraryHaskellDepends = [ base HList OneTuple ];
        description = "Functions to convert between tuples and HLists";
        license = "unknown";
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tuple-lenses" = callPackage
@@ -315484,7 +315183,6 @@ self: {
        libraryHaskellDepends = [ base HList template-haskell ];
        description = "Morph between tuples, or convert them from and to HLists";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "tuple-ops" = callPackage
@@ -315820,7 +315518,6 @@ self: {
        ];
        description = "An equational theorem prover";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "twee";
      }) {};
 
@@ -315911,7 +315608,6 @@ self: {
        libraryHaskellDepends = [ base eventloop ];
        description = "Tree type and show functions for lab assignment of University of Twente. Contains RoseTree and RedBlackTree";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "twentefp-graphs" = callPackage
@@ -317551,7 +317247,6 @@ self: {
        ];
        description = "Admin console framework";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "typed-digits" = callPackage
@@ -320311,7 +320006,6 @@ self: {
        testHaskellDepends = [ base int-like mtl optics prop-unit ];
        description = "A union-find/map data structure";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "union" = callPackage
@@ -322681,7 +322375,6 @@ self: {
        ];
        description = "Painfully simple URL deployment";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "urn" = callPackage
@@ -322912,7 +322605,6 @@ self: {
        ];
        description = "A mysql-haskell backend for the users library";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "users-persistent" = callPackage
@@ -323453,7 +323145,6 @@ self: {
        executableHaskellDepends = [ base uuagc-cabal ];
        description = "Attribute Grammar System of Universiteit Utrecht";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "uuagc";
      }) {};
 
@@ -323627,7 +323318,6 @@ self: {
        ];
        description = "Orphan instances for the UUID datatype";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "uuid-quasi" = callPackage
@@ -326067,7 +325757,6 @@ self: {
        ];
        description = "types for ingesting vflow data with aeson";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "vformat" = callPackage
@@ -328470,7 +328159,6 @@ self: {
        ];
        description = "Route to different middlewares based on the incoming Accept header";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wai-middleware-crowd" = callPackage
@@ -328913,7 +328601,6 @@ self: {
        ];
        description = "Route Wai middlewares based on HTTP verbs";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wai-predicates" = callPackage
@@ -329224,7 +328911,6 @@ self: {
        ];
        description = "An alternative session middleware for WAI";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wai-session-clientsession" = callPackage
@@ -329465,7 +329151,6 @@ self: {
          transformers wai wai-websockets websockets
        ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wai-util" = callPackage
@@ -329753,7 +329438,6 @@ self: {
        ];
        description = "Warp based on QUIC";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "warp-static" = callPackage
@@ -330464,7 +330148,6 @@ self: {
        ];
        description = "Use boomerang for type-safe URL parsers/printers";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routes-generics" = callPackage
@@ -330476,7 +330159,6 @@ self: {
        libraryHaskellDepends = [ base parsec text web-routes ];
        description = "portable, type-safe URL routing";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routes-happstack" = callPackage
@@ -330492,7 +330174,6 @@ self: {
        ];
        description = "Adds support for using web-routes with Happstack";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routes-hsp" = callPackage
@@ -330516,7 +330197,6 @@ self: {
        libraryHaskellDepends = [ base web-routes ];
        description = "Extends web-routes with mtl-based MonadIO / MonadTrans RouteT instances";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routes-quasi" = callPackage
@@ -330560,7 +330240,6 @@ self: {
        testHaskellDepends = [ base hspec HUnit QuickCheck web-routes ];
        description = "Support for deriving PathInfo using Template Haskell";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routes-transformers" = callPackage
@@ -330589,7 +330268,6 @@ self: {
        ];
        description = "Library for maintaining correctness of URLs within an application";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "web-routing" = callPackage
@@ -331665,7 +331343,6 @@ self: {
        ];
        description = "Simple streaming RPC mechanism using WebSockets";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "websockets-simple" = callPackage
@@ -331690,7 +331367,6 @@ self: {
        ];
        description = "Composable websockets clients";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "websockets-simple-extra" = callPackage
@@ -331701,7 +331377,6 @@ self: {
        sha256 = "1ckni1imxh4k1nxivvj9p1mffzvdmyjc20nas8b90dkkxblgnk1j";
        libraryHaskellDepends = [ base mtl websockets-simple ];
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "websockets-snap" = callPackage
@@ -332176,7 +331851,6 @@ self: {
        ];
        description = "Solver-agnostic symbolic values support for issuing queries";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "quickstart";
      }) {};
 
@@ -332627,7 +332301,6 @@ self: {
        ];
        description = "Graphical indicator for WildBind";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wild-bind-task-x11" = callPackage
@@ -332644,7 +332317,6 @@ self: {
        testHaskellDepends = [ base ];
        description = "Task to install and export everything you need to use WildBind in X11";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "wild-bind-x11" = callPackage
@@ -332666,7 +332338,6 @@ self: {
        testToolDepends = [ hspec-discover ];
        description = "X11-specific implementation for WildBind";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "willow" = callPackage
@@ -334248,7 +333919,6 @@ self: {
        ];
        description = "A web interface for Wrecker, the HTTP Performance Benchmarker";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "wrecker-ui";
      }) {};
 
@@ -335416,7 +335086,6 @@ self: {
        ];
        description = "A cffi-based python binding for X";
        license = lib.licenses.asl20;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "xcffibgen";
      }) {};
 
@@ -337593,7 +337262,6 @@ self: {
        ];
        testToolDepends = [ tasty-discover ];
        license = lib.licenses.mpl20;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "xrefcheck";
      }) {};
 
@@ -338539,7 +338207,6 @@ self: {
        ];
        description = "Support for parsing and rendering YAML documents";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "yaml-union" = callPackage
@@ -339054,7 +338721,6 @@ self: {
        testHaskellDepends = [ base doctest ];
        description = "Pattern functors and instances for types in the containers package";
        license = lib.licenses.agpl3Plus;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.sellout ];
      }) {};
 
@@ -339073,7 +338739,6 @@ self: {
        ];
        description = "Hedgehog testing support for the Yaya recursion scheme library";
        license = lib.licenses.agpl3Plus;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.sellout ];
      }) {};
 
@@ -339090,7 +338755,6 @@ self: {
        testHaskellDepends = [ base doctest ];
        description = "QuickCheck testing support for the Yaya recursion scheme library";
        license = lib.licenses.agpl3Plus;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.sellout ];
      }) {};
 
@@ -339126,7 +338790,6 @@ self: {
        testHaskellDepends = [ base doctest hedgehog yaya yaya-hedgehog ];
        description = "Non-total extensions to the Yaya recursion scheme library";
        license = lib.licenses.agpl3Plus;
-       hydraPlatforms = lib.platforms.none;
        maintainers = [ lib.maintainers.sellout ];
      }) {};
 
@@ -343024,7 +342687,6 @@ self: {
        testHaskellDepends = [ base directory process temporary ];
        description = "Embedded programming in haskell using the Copilot stream DSL and Zephyr";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "zero" = callPackage
@@ -343059,7 +342721,6 @@ self: {
        ];
        description = "Post to 0bin services";
        license = lib.licenses.mit;
-       hydraPlatforms = lib.platforms.none;
        mainProgram = "zerobin";
      }) {};
 
