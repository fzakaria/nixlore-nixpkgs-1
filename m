From: "Travis Whitaker" <pi.boy.travis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-prelude: not broken
Date: Fri, 06 Sep 2024 04:19:56 +0000
Message-ID: <339976.patch.c2e11f52041d@nixpkgs.nixlore.dev>
In-Reply-To: <339976@nixpkgs.nixlore.dev>
References: <339976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339976/commits/c2e11f52041dd752ac6e73b426d3a509b427774c
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/broken.yaml     |   1 -
 .../transitive-broken.yaml                    | 147 +-----------------
 .../haskell-modules/hackage-packages.nix      |   1 -
 3 files changed, 1 insertion(+), 148 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index f76679137c90..69c1d1eb9d1d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -799,7 +799,6 @@ broken-packages:
   - clanki # failure in job https://hydra.nixos.org/build/233196970 at 2023-09-02
   - clarifai # failure in job https://hydra.nixos.org/build/233229480 at 2023-09-02
   - CLASE # failure in job https://hydra.nixos.org/build/233234459 at 2023-09-02
-  - clash-prelude # failure in job https://hydra.nixos.org/build/233252128 at 2023-09-02
   - Clash-Royale-Hack-Cheats # failure in job https://hydra.nixos.org/build/233216034 at 2023-09-02
   - ClasshSS # failure in job https://hydra.nixos.org/build/255688076 at 2024-04-16
   - ClassLaws # failure in job https://hydra.nixos.org/build/233243019 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 2471fca15bfe..3d27a1ee613d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -6,22 +6,16 @@ dont-distribute-packages:
 
  - 4Blocks
  - AC-Vector-Fancy
- - ADPfusion
- - ADPfusionForest
- - ADPfusionSet
  - AERN-Net
  - AERN-Real
  - AERN-Real-Double
  - AERN-Real-Interval
  - AERN-RnToRm
- - AERN-RnToRm-Plot
  - ASN1
  - AbortT-monadstf
  - AbortT-mtl
  - Advgame
  - Advise-me
- - AlgoRhythm
- - AlignmentAlgorithms
  - AndroidViewHierarchyImporter
  - Annotations
  - ApplePush
@@ -34,31 +28,17 @@ dont-distribute-packages:
  - BerlekampAlgorithm
  - BesselJ
  - BioHMM
- - Biobase
- - BiobaseBlast
  - BiobaseDotP
- - BiobaseENA
  - BiobaseEnsembl
- - BiobaseFR3D
- - BiobaseFasta
  - BiobaseHTTP
- - BiobaseHTTPTools
- - BiobaseInfernal
  - BiobaseMAF
- - BiobaseTrainingData
- - BiobaseTurner
- - BiobaseTypes
- - BiobaseVienna
- - BiobaseXNA
  - BirdPP
  - Bitly
- - BlastHTTP
  - Blobs
  - BlogLiterately-diagrams
  - Bookshelf
  - CBOR
  - CC-delcont-alt
- - CMCompare
  - CPBrainfuck
  - CSPM-FiringRules
  - CSPM-Interpreter
@@ -87,7 +67,6 @@ dont-distribute-packages:
  - DefendTheKing
  - DifferenceLogic
  - DisTract
- - DnaProteinAlignment
  - DocTest
  - DrHylo
  - Dust
@@ -101,7 +80,6 @@ dont-distribute-packages:
  - EsounD
  - EtaMOO
  - Etage-Graph
- - Eternal10Seconds
  - Etherbunny
  - EventSocket
  - FComp
@@ -119,8 +97,6 @@ dont-distribute-packages:
  - Flint2-Examples
  - Flippi
  - ForSyDe
- - Forestry
- - FormalGrammars
  - Foster
  - Frames-dsv
  - Frames-map-reduce
@@ -128,27 +104,18 @@ dont-distribute-packages:
  - GLFW-OGL
  - GLFW-task
  - GPX
- - GPipe-Collada
- - GPipe-Examples
- - GPipe-GLFW
- - GPipe-GLFW4
- - GPipe-TextureLoad
  - GeBoP
  - GenI
  - Genbank
- - Gene-CluEDO
- - GenussFold
  - GlomeView
  - GoogleDirections
  - GoogleSB
  - GoogleTranslate
- - GrammarProducts
  - GraphHammer
  - GraphHammer-examples
  - Grow
  - GrowlNotify
  - Gtk2hsGenerics
- - GtkGLTV
  - GtkTV
  - GuiHaskell
  - GuiTV
@@ -184,7 +151,6 @@ dont-distribute-packages:
  - HPhone
  - HPlot
  - HPong
- - HQu
  - HROOT
  - HROOT-graf
  - HROOT-hist
@@ -214,7 +180,6 @@ dont-distribute-packages:
  - Hawk
  - Hayoo
  - Hedi
- - Hieroglyph
  - HiggsSet
  - Hipmunk-Utils
  - HipmunkPlayground
@@ -260,7 +225,6 @@ dont-distribute-packages:
  - LslPlus
  - Lucu
  - Lykah
- - MC-Fold-DP
  - MFlow
  - MIP-glpk
  - MSQueue
@@ -276,14 +240,12 @@ dont-distribute-packages:
  - MonadLab
  - Monaris
  - Monatron-IO
- - Mondrian
  - Monocle
  - MuCheck-HUnit
  - MuCheck-Hspec
  - MuCheck-QuickCheck
  - MuCheck-SmallCheck
  - Munkres-simple
- - MutationOrder
  - NGLess
  - NTRU
  - NaCl
@@ -298,7 +260,6 @@ dont-distribute-packages:
  - Nomyx-Rules
  - Nomyx-Web
  - NonEmptyList
- - Nussinov78
  - OnRmt
  - OpenAFP-Utils
  - OpenGLCheck
@@ -324,13 +285,6 @@ dont-distribute-packages:
  - RESTng
  - RJson
  - RMP
- - RNAFold
- - RNAFoldProgs
- - RNAdesign
- - RNAdraw
- - RNAlien
- - RNAwolf
- - Raincat
  - Ranka
  - Rlang-QQ
  - RollingDirectory
@@ -353,7 +307,6 @@ dont-distribute-packages:
  - Shellac-editline
  - Shellac-haskeline
  - Shellac-readline
- - ShortestPathProblems
  - Shpadoinkle-backend-pardiff
  - Shpadoinkle-backend-snabbdom
  - Shpadoinkle-backend-static
@@ -370,11 +323,9 @@ dont-distribute-packages:
  - SimpleLog
  - SimpleServer
  - Smooth
- - Snusmumrik
  - SoccerFun
  - SoccerFunGL
  - SourceGraph
- - SpacePrivateers
  - SpinCounter
  - StockholmAlignment
  - Strafunski-Sdf2Haskell
@@ -384,7 +335,6 @@ dont-distribute-packages:
  - TastyTLT
  - Taxonomy
  - TaxonomyTools
- - TeaHS
  - TreeCounter
  - Treiber
  - TrieMap
@@ -394,7 +344,6 @@ dont-distribute-packages:
  - URLT
  - UTFTConverter
  - UrlDisp
- - ViennaRNA-extras
  - WEditorBrick
  - WEditorHyphen
  - WL500gPControl
@@ -406,7 +355,6 @@ dont-distribute-packages:
  - WebBits-multiplate
  - WebCont
  - Wired
- - WordAlignment
  - WringTwistree
  - WxGeneric
  - XML
@@ -474,10 +422,6 @@ dont-distribute-packages:
  - alloy-proxy-fd
  - alms
  - alpha
- - alsa-gui
- - alsa-pcm-tests
- - alsa-seq-tests
- - alto
  - amazon-emailer-client-snap
  - amby
  - ampersand
@@ -488,7 +432,6 @@ dont-distribute-packages:
  - anatomy
  - animate-example
  - animate-frames
- - animate-preview
  - animate-sdl2
  - annah
  - anonymous-sums-tests
@@ -562,10 +505,6 @@ dont-distribute-packages:
  - autoapply
  - automata
  - autonix-deps-kf5
- - avers
- - avers-api
- - avers-api-docs
- - avers-server
  - aviation-cessna172-diagrams
  - aviation-cessna172-weight-balance
  - aviation-navigation
@@ -614,17 +553,12 @@ dont-distribute-packages:
  - batchd
  - batchd-core
  - batchd-docker
- - batchd-libvirt
  - batching
  - battlenet-yesod
  - battleplace-api
  - battleships
  - bayes-stack
  - bbi
- - bdcs
- - bdcs-api
- - beam-automigrate
- - beam-postgres
  - beam-th
  - beautifHOL
  - bech32-th
@@ -796,7 +730,6 @@ dont-distribute-packages:
  - cfopu
  - chainweb-mining-client
  - chakra
- - chalkboard-viewer
  - chapelure
  - charade
  - chart-cli
@@ -824,7 +757,6 @@ dont-distribute-packages:
  - chu2
  - chuchu
  - chunks
- - circuit-notation
  - citation-resolve
  - citeproc-hs-pandoc-filter
  - clac
@@ -832,17 +764,7 @@ dont-distribute-packages:
  - claferIG
  - claferwiki
  - clash
- - clash-ghc
- - clash-lib
  - clash-lib-hedgehog
- - clash-multisignal
- - clash-prelude-hedgehog
- - clash-prelude-quickcheck
- - clash-shake
- - clash-systemverilog
- - clash-verilog
- - clash-vhdl
- - clashilator
  - classify-frog
  - classy-effects
  - classy-effects-th
@@ -869,7 +791,6 @@ dont-distribute-packages:
  - clippings
  - cloud-haskell
  - cloud-seeder
- - cloudyfs
  - clr-bindings
  - clr-inline
  - clua
@@ -878,7 +799,6 @@ dont-distribute-packages:
  - clutterhs
  - cmathml3
  - cmptype
- - cmv
  - cnc-spec-compiler
  - co-feldspar
  - cobot-io
@@ -1098,7 +1018,6 @@ dont-distribute-packages:
  - definitive-graphics
  - definitive-parser
  - definitive-reactive
- - definitive-sound
  - defun
  - deka-tests
  - delaunay
@@ -1268,7 +1187,6 @@ dont-distribute-packages:
  - esotericbot
  - esqueleto-postgis
  - esqueleto-streaming
- - essence-of-live-coding-PortMidi
  - essence-of-live-coding-gloss
  - essence-of-live-coding-gloss-example
  - essence-of-live-coding-pulse
@@ -1288,7 +1206,6 @@ dont-distribute-packages:
  - ethereum-merkle-patricia-db
  - eths-rlp
  - euphoria
- - evdev-streamly
  - event-monad
  - eventful-core
  - eventful-dynamodb
@@ -1298,7 +1215,6 @@ dont-distribute-packages:
  - eventful-sqlite
  - eventful-test-helpers
  - eventloop
- - eventsource-geteventstore-store
  - eventsource-store-specs
  - eventsource-stub-store
  - eventuo11y-batteries
@@ -1324,7 +1240,6 @@ dont-distribute-packages:
  - factual-api
  - fadno
  - fair
- - fallingblocks
  - family-tree
  - fast-arithmetic
  - fast-bech32
@@ -1423,7 +1338,6 @@ dont-distribute-packages:
  - free-functors
  - free-game
  - free-theorems-seq-webui
- - freekick2
  - freelude
  - freer-converse
  - freer-simple-catching
@@ -1456,10 +1370,8 @@ dont-distribute-packages:
  - functor-monad
  - funflow
  - funflow-nix
- - funion
  - funnyprint
  - funsat
- - fwgl-glfw
  - g2
  - g2q
  - g3p-hash
@@ -1475,10 +1387,7 @@ dont-distribute-packages:
  - geek
  - geek-server
  - gegl
- - gelatin-freetype2
  - gelatin-fruity
- - gelatin-gl
- - gelatin-sdl2
  - gelatin-shaders
  - gemini-router
  - gemini-textboard
@@ -1544,7 +1453,6 @@ dont-distribute-packages:
  - gltf-loader
  - glualint
  - gmap
- - gmndl
  - gnome-desktop
  - gnomevfs
  - gnss-converters
@@ -1776,9 +1684,7 @@ dont-distribute-packages:
  - grenade
  - greskell
  - greskell-websocket
- - grid-proto
  - gridbounds
- - gridland
  - grisette
  - grisette-monad-coroutine
  - gross
@@ -1790,8 +1696,6 @@ dont-distribute-packages:
  - groundhog-th
  - grpc-etcd-client
  - grpc-haskell
- - gruff
- - gruff-examples
  - gsc-weighting
  - gscholar-rss
  - gsl-random-fu
@@ -1803,9 +1707,7 @@ dont-distribute-packages:
  - gtk2hs-cast-glade
  - gtk2hs-cast-gnomevfs
  - gtk2hs-cast-gtk
- - gtk2hs-cast-gtkglext
  - gtk2hs-cast-gtksourceview2
- - gtkimageview
  - gtkrsync
  - guarded-rewriting
  - guess-combinator
@@ -1846,8 +1748,6 @@ dont-distribute-packages:
  - hakyll-ogmarkup
  - hakyll-shortcut-links
  - halberd
- - halide-JuicyPixels
- - halide-arrayfire
  - hall-symbols
  - halma-gui
  - halma-telegram-bot
@@ -1890,7 +1790,6 @@ dont-distribute-packages:
  - hashable-accelerate
  - hashflare
  - hask-home
- - haskanoid
  - haskdeep
  - haskeem
  - haskell-admin
@@ -2134,7 +2033,6 @@ dont-distribute-packages:
  - hoppy-std
  - hotswap
  - hp2any-graph
- - hp2any-manager
  - hpaco
  - hpaco-lib
  - hpage
@@ -2223,7 +2121,6 @@ dont-distribute-packages:
  - http-client-rustls
  - http-enumerator
  - http-exchange
- - http-exchange-instantiations
  - http-response-decoder
  - http2-client-grpc
  - http2-grpc-proto-lens
@@ -2280,7 +2177,6 @@ dont-distribute-packages:
  - hyperpublic
  - i
  - iException
- - ice40-prim
  - ide-backend
  - ide-backend-server
  - ideas-math
@@ -2342,7 +2238,6 @@ dont-distribute-packages:
  - ipc
  - ipld-cid
  - ipprint
- - iptadmin
  - irc-fun-bot
  - irc-fun-client
  - irc-fun-color
@@ -2426,7 +2321,6 @@ dont-distribute-packages:
  - kafka-device-joystick
  - kafka-device-leap
  - kafka-device-spacenav
- - kafka-device-vrpn
  - kaleidoscope
  - kansas-lava
  - kansas-lava-cores
@@ -2449,9 +2343,6 @@ dont-distribute-packages:
  - keera-hails-reactive-wx
  - keera-hails-reactive-yampa
  - keera-hails-reactivelenses
- - keera-posture
- - keid-resource-gltf
- - keid-ui-dearimgui
  - kerry
  - kevin
  - key-vault
@@ -2534,7 +2425,6 @@ dont-distribute-packages:
  - legion-discovery
  - legion-discovery-client
  - legion-extra
- - leksah
  - leksah-server
  - lens-accelerate
  - lens-utils
@@ -2573,7 +2463,6 @@ dont-distribute-packages:
  - linnet-conduit
  - linux-ptrace
  - lio-eci11
- - lion
  - liquid-base
  - liquid-bytestring
  - liquid-containers
@@ -2593,7 +2482,6 @@ dont-distribute-packages:
  - listenbrainz-client
  - liszt
  - lit
- - live-sequencer
  - llvm
  - llvm-analysis
  - llvm-base-types
@@ -2628,7 +2516,6 @@ dont-distribute-packages:
  - lol-tests
  - lol-typing
  - loli
- - longshot
  - looksee
  - looksee-trip
  - loop-effin
@@ -2643,7 +2530,6 @@ dont-distribute-packages:
  - lucid-colonnade
  - lucienne
  - lui
- - luminance-samples
  - lvish
  - lz4-conduit
  - lzma-enumerator
@@ -2663,14 +2549,12 @@ dont-distribute-packages:
  - majority
  - make-package
  - manatee
- - manatee-all
  - manatee-anything
  - manatee-browser
  - manatee-core
  - manatee-curl
  - manatee-editor
  - manatee-filemanager
- - manatee-imageviewer
  - manatee-ircclient
  - manatee-mplayer
  - manatee-pdfviewer
@@ -2722,13 +2606,10 @@ dont-distribute-packages:
  - micro-gateway
  - microdns
  - microformats2-types
- - midimory
  - mighttpd
  - minecraft-data
  - minesweeper
  - mini-egison
- - minilight
- - minilight-lua
  - minimung
  - minioperational
  - minirotate
@@ -2768,8 +2649,6 @@ dont-distribute-packages:
  - monarch
  - monetdb-mapi
  - mongrel2-handler
- - monky
- - monomer-flatpak-example
  - monte-carlo
  - moo
  - moo-nad
@@ -2790,8 +2669,6 @@ dont-distribute-packages:
  - mpretty
  - mprover
  - mps
- - mptcp-pm
- - mptcpanalyzer
  - msgpack-aeson
  - msgpack-arbitrary
  - msgpack-binary
@@ -2850,7 +2727,6 @@ dont-distribute-packages:
  - mxnet-dataiter
  - mxnet-examples
  - mxnet-nn
- - myTestlll
  - mysnapsession-example
  - mysql-haskell-nem
  - mysql-haskell-openssl
@@ -2937,12 +2813,10 @@ dont-distribute-packages:
  - numhask-test
  - nyan
  - nymphaea
- - nyx-game
  - oath
  - oauth2-jwt-bearer
  - obdd
  - oberon0
- - obj
  - objectid
  - objective
  - ochan
@@ -2950,7 +2824,6 @@ dont-distribute-packages:
  - octane
  - octohat
  - octopus
- - oculus
  - odd-jobs
  - off-simple
  - ogma-cli
@@ -3082,7 +2955,6 @@ dont-distribute-packages:
  - pianola
  - pier
  - pine
- - ping
  - pinpon
  - pipe-enumerator
  - pipes-attoparsec-streaming
@@ -3100,7 +2972,6 @@ dont-distribute-packages:
  - pipes-p2p-examples
  - pisigma
  - pitchtrack
- - piyo
  - pkgtreediff
  - planet-mitchell
  - playlists-http
@@ -3117,8 +2988,6 @@ dont-distribute-packages:
  - poly-rec
  - polydata
  - polysemy-RandomFu
- - polysemy-account
- - polysemy-account-api
  - polysemy-chronos
  - polysemy-conc
  - polysemy-db
@@ -3227,7 +3096,6 @@ dont-distribute-packages:
  - push-notify-ccs
  - push-notify-general
  - puzzle-draw-cmdline
- - pvd
  - qd-vec
  - qhs
  - qhull
@@ -3332,9 +3200,7 @@ dont-distribute-packages:
  - reflex-dom-colonnade
  - reflex-dynamic-containers
  - reflex-gloss-scene
- - reflex-libtelnet
  - reflex-localize
- - reflex-localize-dom
  - reflex-monad-auth
  - reflex-potatoes
  - reform-blaze
@@ -3362,7 +3228,6 @@ dont-distribute-packages:
  - regular-web
  - regular-xmlpickler
  - reheat
- - rel8
  - relational-postgresql8
  - relational-query
  - relational-query-HDBC
@@ -3403,8 +3268,6 @@ dont-distribute-packages:
  - restricted-workers
  - rethinkdb-model
  - rethinkdb-wereHamster
- - retroclash-lib
- - retroclash-sim
  - rewrite
  - rewriting
  - rezoom
@@ -3710,7 +3573,6 @@ dont-distribute-packages:
  - solr
  - souffle-dsl
  - source-code-server
- - spade
  - sparkle
  - sparrow
  - sparsebit
@@ -3760,7 +3622,6 @@ dont-distribute-packages:
  - stackage-upload
  - stackage2nix
  - stackctl
- - starrover2
  - stateful-mtl
  - static-closure
  - statistics-dirichlet
@@ -3805,9 +3666,7 @@ dont-distribute-packages:
  - sunroof-examples
  - sunroof-server
  - supercollider-ht
- - supercollider-midi
  - superconstraints
- - supernova
  - supply-chain
  - supply-next
  - sv
@@ -3817,7 +3676,6 @@ dont-distribute-packages:
  - svgone
  - swapper
  - sweet-egison
- - switch
  - syb-with-class-instances-text
  - sydtest-amqp
  - sydtest-webdriver-screenshot
@@ -3991,7 +3849,6 @@ dont-distribute-packages:
  - twidge
  - twilight-stm
  - twill
- - twirl
  - twitter-enumerator
  - txt
  - type-assertions
@@ -4173,6 +4030,7 @@ dont-distribute-packages:
  - webcrank-wai
  - webdriver-w3c
  - webify
+ - webkitgtk3-javascriptcore
  - webserver
  - websockets-rpc
  - websockets-simple
@@ -4189,9 +4047,6 @@ dont-distribute-packages:
  - wheb-strapped
  - whitespace
  - wholepixels
- - wikimusic-api
- - wikimusic-api-spec
- - wikimusic-ssr
  - wikipedia4epub
  - wild-bind-indicator
  - wild-bind-task-x11
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index ab91a00f78d3..33d8a2d92ff3 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -66557,7 +66557,6 @@ self: {
        description = "Clash: a functional hardware description language - Prelude library";
        license = lib.licenses.bsd2;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "clash-prelude-hedgehog" = callPackage
