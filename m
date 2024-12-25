From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.0.preview2 -> 3.4.1
Date: Wed, 25 Dec 2024 11:30:25 +0000
Message-ID: <368092.c2561849227@nixpkgs.nixlore.dev>
In-Reply-To: <368092@nixpkgs.nixlore.dev>
References: <368092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368092#issuecomment-2561849227
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368092`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- rubyPackages_3_4.ovirt-engine-sdk
- rubyPackages_3_4.prism
- rubyPackages_3_4.ruby-lsp
- rubyPackages_3_4.scrypt

  :white_check_mark: 385 packages built:

- rubyPackages_3_4.actioncable
- rubyPackages_3_4.actionmailbox
- rubyPackages_3_4.actionmailer
- rubyPackages_3_4.actionpack
- rubyPackages_3_4.actiontext
- rubyPackages_3_4.actionview
- rubyPackages_3_4.activejob
- rubyPackages_3_4.activemodel
- rubyPackages_3_4.activerecord
- rubyPackages_3_4.activestorage
- rubyPackages_3_4.activesupport
- rubyPackages_3_4.addressable
- rubyPackages_3_4.ansi
- rubyPackages_3_4.ast
- rubyPackages_3_4.atk
- rubyPackages_3_4.awesome_print
- rubyPackages_3_4.backport
- rubyPackages_3_4.bacon
- rubyPackages_3_4.base64
- rubyPackages_3_4.benchmark
- rubyPackages_3_4.bigdecimal
- rubyPackages_3_4.bindata
- rubyPackages_3_4.builder
- rubyPackages_3_4.byebug
- rubyPackages_3_4.cairo
- rubyPackages_3_4.cairo-gobject
- rubyPackages_3_4.camping
- rubyPackages_3_4.certified
- rubyPackages_3_4.charlock_holmes
- rubyPackages_3_4.claide
- rubyPackages_3_4.clamp
- rubyPackages_3_4.cld3
- rubyPackages_3_4.cocoapods
- rubyPackages_3_4.cocoapods-acknowledgements
- rubyPackages_3_4.cocoapods-art
- rubyPackages_3_4.cocoapods-browser
- rubyPackages_3_4.cocoapods-clean
- rubyPackages_3_4.cocoapods-clean_build_phases_scripts
- rubyPackages_3_4.cocoapods-coverage
- rubyPackages_3_4.cocoapods-deintegrate
- rubyPackages_3_4.cocoapods-dependencies
- rubyPackages_3_4.cocoapods-deploy
- rubyPackages_3_4.cocoapods-disable-podfile-validations
- rubyPackages_3_4.cocoapods-downloader
- rubyPackages_3_4.cocoapods-expert-difficulty
- rubyPackages_3_4.stringio
- rubyPackages_3_4.syntax_tree
- rubyPackages_3_4.syntax_tree-haml
- rubyPackages_3_4.syntax_tree-rbs
- rubyPackages_3_4.taglib-ruby
- rubyPackages_3_4.temple
- rubyPackages_3_4.terminal-table
- rubyPackages_3_4.thor
- rubyPackages_3_4.thrift
- rubyPackages_3_4.tilt
- rubyPackages_3_4.timeout
- rubyPackages_3_4.tiny_tds
- rubyPackages_3_4.treetop
- rubyPackages_3_4.tty-color
- rubyPackages_3_4.tty-command
- rubyPackages_3_4.tty-option
- rubyPackages_3_4.typhoeus
- rubyPackages_3_4.tzinfo
- rubyPackages_3_4.uglifier
- rubyPackages_3_4.unf
- rubyPackages_3_4.unf_ext
- rubyPackages_3_4.unicode-blocks
- rubyPackages_3_4.unicode-display_width
- rubyPackages_3_4.unicode-name
- rubyPackages_3_4.unicode-scripts
- rubyPackages_3_4.unicode-types
- rubyPackages_3_4.uri
- rubyPackages_3_4.uuid4r
- rubyPackages_3_4.webmention
- rubyPackages_3_4.webrick
- rubyPackages_3_4.websocket-driver
- rubyPackages_3_4.websocket-extensions
- rubyPackages_3_4.whois
- rubyPackages_3_4.xcodeproj
- rubyPackages_3_4.xctasks
- rubyPackages_3_4.yard
- rubyPackages_3_4.zeitwerk
- rubyPackages_3_4.zookeeper
- ruby_3_4
- ruby_3_4.devdoc

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- rubyPackages_3_4.libv8
- rubyPackages_3_4.ovirt-engine-sdk

  :x: 1 package failed to build:

- rubyPackages_3_4.uuid4r

  :white_check_mark: 385 packages built:

- rubyPackages_3_4.actioncable
- rubyPackages_3_4.actionmailbox
- rubyPackages_3_4.actionmailer
- rubyPackages_3_4.actionpack
- rubyPackages_3_4.actiontext
- rubyPackages_3_4.actionview
- rubyPackages_3_4.activejob
- rubyPackages_3_4.activemodel
- rubyPackages_3_4.activerecord
- rubyPackages_3_4.activestorage
- rubyPackages_3_4.activesupport
- rubyPackages_3_4.addressable
- rubyPackages_3_4.ansi
- rubyPackages_3_4.ast
- rubyPackages_3_4.atk
- rubyPackages_3_4.awesome_print
- rubyPackages_3_4.backport
- rubyPackages_3_4.bacon
- rubyPackages_3_4.base64
- rubyPackages_3_4.benchmark
- rubyPackages_3_4.bigdecimal
- rubyPackages_3_4.bindata
- rubyPackages_3_4.builder
- rubyPackages_3_4.byebug
- rubyPackages_3_4.cairo
- rubyPackages_3_4.cairo-gobject
- rubyPackages_3_4.camping
- rubyPackages_3_4.certified
- rubyPackages_3_4.charlock_holmes
- rubyPackages_3_4.claide
- rubyPackages_3_4.clamp
- rubyPackages_3_4.cld3
- rubyPackages_3_4.cocoapods
- rubyPackages_3_4.cocoapods-acknowledgements
- rubyPackages_3_4.cocoapods-art
- rubyPackages_3_4.cocoapods-browser
- rubyPackages_3_4.cocoapods-clean
- rubyPackages_3_4.cocoapods-clean_build_phases_scripts
- rubyPackages_3_4.cocoapods-coverage
- rubyPackages_3_4.cocoapods-deintegrate
- rubyPackages_3_4.cocoapods-dependencies
- rubyPackages_3_4.cocoapods-deploy
- rubyPackages_3_4.cocoapods-disable-podfile-validations
- rubyPackages_3_4.cocoapods-downloader
- rubyPackages_3_4.cocoapods-expert-difficulty
- rubyPackages_3_4.cocoapods-fix-react-native
- rubyPackages_3_4.cocoapods-generate
- rubyPackages_3_4.cocoapods-git_url_rewriter
- rubyPackages_3_4.cocoapods-keys
- rubyPackages_3_4.cocoapods-open
- rubyPackages_3_4.cocoapods-plugins
- rubyPackages_3_4.cocoapods-search
- rubyPackages_3_4.cocoapods-testing
- rubyPackages_3_4.cocoapods-trunk
- rubyPackages_3_4.cocoapods-try
- rubyPackages_3_4.cocoapods-try-release-fix
- rubyPackages_3_4.cocoapods-update-if-you-dare
- rubyPackages_3_4.cocoapods-whitelist
- rubyPackages_3_4.cocoapods-wholemodule
- rubyPackages_3_4.coderay
- rubyPackages_3_4.coffee-script
- rubyPackages_3_4.coffee-script-source
- rubyPackages_3_4.colorator
- rubyPackages_3_4.colored
- rubyPackages_3_4.colored2
- rubyPackages_3_4.commonmarker
- rubyPackages_3_4.concurrent-ruby
- rubyPackages_3_4.connection_pool
- rubyPackages_3_4.crabstone
- rubyPackages_3_4.crass
- rubyPackages_3_4.csv
- rubyPackages_3_4.curb
- rubyPackages_3_4.curses
- rubyPackages_3_4.daemons
- rubyPackages_3_4.data_objects
- rubyPackages_3_4.date
- rubyPackages_3_4.dentaku
- rubyPackages_3_4.dep-selector-libgecode
- rubyPackages_3_4.diff-lcs
- rubyPackages_3_4.differ
- rubyPackages_3_4.digest-sha3
- rubyPackages_3_4.dip
- rubyPackages_3_4.dnsruby
- rubyPackages_3_4.do_sqlite3
- rubyPackages_3_4.docile
- rubyPackages_3_4.domain_name
- rubyPackages_3_4.dotenv
- rubyPackages_3_4.drb
- rubyPackages_3_4.e2mmap
- rubyPackages_3_4.elftools
- rubyPackages_3_4.em-websocket
- rubyPackages_3_4.erb-formatter
- rubyPackages_3_4.erubi
- rubyPackages_3_4.ethon
- rubyPackages_3_4.eventmachine
- rubyPackages_3_4.excon
- rubyPackages_3_4.execjs
- rubyPackages_3_4.faraday
- rubyPackages_3_4.faraday-net_http
- rubyPackages_3_4.ffi
- rubyPackages_3_4.ffi-compiler
- rubyPackages_3_4.ffi-rzmq-core
- rubyPackages_3_4.fiddle
- rubyPackages_3_4.fog-core
- rubyPackages_3_4.fog-dnsimple
- rubyPackages_3_4.fog-json
- rubyPackages_3_4.formatador
- rubyPackages_3_4.forwardable-extended
- rubyPackages_3_4.gdk3
- rubyPackages_3_4.gdk_pixbuf2
- rubyPackages_3_4.gemoji
- rubyPackages_3_4.gio2
- rubyPackages_3_4.git
- rubyPackages_3_4.github-pages
- rubyPackages_3_4.github-pages-health-check
- rubyPackages_3_4.gitlab-markup
- rubyPackages_3_4.glib2
- rubyPackages_3_4.globalid
- rubyPackages_3_4.gobject-introspection
- rubyPackages_3_4.gpgme
- rubyPackages_3_4.gtk3
- rubyPackages_3_4.haml
- rubyPackages_3_4.hashie
- rubyPackages_3_4.highline
- rubyPackages_3_4.hike
- rubyPackages_3_4.hitimes
- rubyPackages_3_4.hpricot
- rubyPackages_3_4.html-pipeline
- rubyPackages_3_4.htmlbeautifier
- rubyPackages_3_4.http
- rubyPackages_3_4.http-accept
- rubyPackages_3_4.http-cookie
- rubyPackages_3_4.http-form_data
- rubyPackages_3_4.httpclient
- rubyPackages_3_4.i18n
- rubyPackages_3_4.iconv
- rubyPackages_3_4.idn-ruby
- rubyPackages_3_4.indieweb-endpoints
- rubyPackages_3_4.io-console
- rubyPackages_3_4.irb
- rubyPackages_3_4.jaro_winkler
- rubyPackages_3_4.jbuilder
- rubyPackages_3_4.jekyll
- rubyPackages_3_4.jekyll-archives
- rubyPackages_3_4.jekyll-avatar
- rubyPackages_3_4.jekyll-coffeescript
- rubyPackages_3_4.jekyll-commonmark
- rubyPackages_3_4.jekyll-commonmark-ghpages
- rubyPackages_3_4.jekyll-compose
- rubyPackages_3_4.jekyll-default-layout
- rubyPackages_3_4.jekyll-favicon
- rubyPackages_3_4.jekyll-feed
- rubyPackages_3_4.jekyll-gist
- rubyPackages_3_4.jekyll-github-metadata
- rubyPackages_3_4.jekyll-include-cache
- rubyPackages_3_4.jekyll-mentions
- rubyPackages_3_4.jekyll-optional-front-matter
- rubyPackages_3_4.jekyll-paginate
- rubyPackages_3_4.jekyll-readme-index
- rubyPackages_3_4.jekyll-redirect-from
- rubyPackages_3_4.jekyll-relative-links
- rubyPackages_3_4.jekyll-remote-theme
- rubyPackages_3_4.jekyll-sass-converter
- rubyPackages_3_4.jekyll-seo-tag
- rubyPackages_3_4.jekyll-sitemap
- rubyPackages_3_4.jekyll-spaceship
- rubyPackages_3_4.jekyll-swiss
- rubyPackages_3_4.jekyll-theme-architect
- rubyPackages_3_4.jekyll-theme-cayman
- rubyPackages_3_4.jekyll-theme-dinky
- rubyPackages_3_4.jekyll-theme-hacker
- rubyPackages_3_4.jekyll-theme-leap-day
- rubyPackages_3_4.jekyll-theme-merlot
- rubyPackages_3_4.jekyll-theme-midnight
- rubyPackages_3_4.jekyll-theme-minimal
- rubyPackages_3_4.jekyll-theme-modernist
- rubyPackages_3_4.jekyll-theme-primer
- rubyPackages_3_4.jekyll-theme-slate
- rubyPackages_3_4.jekyll-theme-tactile
- rubyPackages_3_4.jekyll-theme-time-machine
- rubyPackages_3_4.jekyll-titles-from-headings
- rubyPackages_3_4.jekyll-watch
- rubyPackages_3_4.jekyll-webmention_io
- rubyPackages_3_4.jemoji
- rubyPackages_3_4.jmespath
- rubyPackages_3_4.json
- rubyPackages_3_4.json_pure
- rubyPackages_3_4.jsonpath
- rubyPackages_3_4.jwt
- rubyPackages_3_4.kdl
- rubyPackages_3_4.keystone-engine
- rubyPackages_3_4.kramdown
- rubyPackages_3_4.kramdown-parser-gfm
- rubyPackages_3_4.kramdown-rfc2629
- rubyPackages_3_4.language_server-protocol
- rubyPackages_3_4.libxml-ruby
- rubyPackages_3_4.link-header-parser
- rubyPackages_3_4.lint_roller
- rubyPackages_3_4.liquid
- rubyPackages_3_4.listen
- rubyPackages_3_4.llhttp-ffi
- rubyPackages_3_4.loofah
- rubyPackages_3_4.mab
- rubyPackages_3_4.magic
- rubyPackages_3_4.mail
- rubyPackages_3_4.marcel
- rubyPackages_3_4.markaby
- rubyPackages_3_4.matrix
- rubyPackages_3_4.mercenary
- rubyPackages_3_4.method_source
- rubyPackages_3_4.mime-types
- rubyPackages_3_4.mime-types-data
- rubyPackages_3_4.mini_magick
- rubyPackages_3_4.mini_mime
- rubyPackages_3_4.mini_portile2
- rubyPackages_3_4.minima
- rubyPackages_3_4.minitest
- rubyPackages_3_4.msgpack
- rubyPackages_3_4.multi_json
- rubyPackages_3_4.mustermann
- rubyPackages_3_4.mutex_m
- rubyPackages_3_4.mysql2
- rubyPackages_3_4.nap
- rubyPackages_3_4.native-package-installer
- rubyPackages_3_4.ncursesw
- rubyPackages_3_4.net-http
- rubyPackages_3_4.net-http-persistent
- rubyPackages_3_4.net-imap
- rubyPackages_3_4.net-pop
- rubyPackages_3_4.net-protocol
- rubyPackages_3_4.net-scp
- rubyPackages_3_4.net-smtp
- rubyPackages_3_4.net-ssh
- rubyPackages_3_4.netrc
- rubyPackages_3_4.nio4r
- rubyPackages_3_4.nokogiri
- rubyPackages_3_4.observer
- rubyPackages_3_4.octokit
- rubyPackages_3_4.og-corefoundation
- rubyPackages_3_4.one_gadget
- rubyPackages_3_4.openssl
- rubyPackages_3_4.optimist
- rubyPackages_3_4.opus-ruby
- rubyPackages_3_4.os
- rubyPackages_3_4.pandocomatic
- rubyPackages_3_4.pango
- rubyPackages_3_4.parallel
- rubyPackages_3_4.parser
- rubyPackages_3_4.paru
- rubyPackages_3_4.pastel
- rubyPackages_3_4.pathutil
- rubyPackages_3_4.patron
- rubyPackages_3_4.pcaprub
- rubyPackages_3_4.pg
- rubyPackages_3_4.pkg-config
- rubyPackages_3_4.polyglot
- rubyPackages_3_4.prettier
- rubyPackages_3_4.prettier_print
- rubyPackages_3_4.prism
- rubyPackages_3_4.pry
- rubyPackages_3_4.pry-byebug
- rubyPackages_3_4.pry-doc
- rubyPackages_3_4.psych
- rubyPackages_3_4.public_suffix
- rubyPackages_3_4.puma
- rubyPackages_3_4.pwntools
- rubyPackages_3_4.racc
- rubyPackages_3_4.rack
- rubyPackages_3_4.rack-protection
- rubyPackages_3_4.rack-session
- rubyPackages_3_4.rack-test
- rubyPackages_3_4.rackup
- rubyPackages_3_4.rails
- rubyPackages_3_4.rails-dom-testing
- rubyPackages_3_4.rails-html-sanitizer
- rubyPackages_3_4.railties
- rubyPackages_3_4.rainbow
- rubyPackages_3_4.rake
- rubyPackages_3_4.rb-fsevent
- rubyPackages_3_4.rb-inotify
- rubyPackages_3_4.rb-readline
- rubyPackages_3_4.rbnacl
- rubyPackages_3_4.rbs
- rubyPackages_3_4.rchardet
- rubyPackages_3_4.rdoc
- rubyPackages_3_4.re2
- rubyPackages_3_4.red-colors
- rubyPackages_3_4.redcarpet
- rubyPackages_3_4.redis
- rubyPackages_3_4.redis-client
- rubyPackages_3_4.redis-rack
- rubyPackages_3_4.redis-store
- rubyPackages_3_4.regexp_parser
- rubyPackages_3_4.reline
- rubyPackages_3_4.rest-client
- rubyPackages_3_4.reverse_markdown
- rubyPackages_3_4.rexml
- rubyPackages_3_4.rmagick
- rubyPackages_3_4.rouge
- rubyPackages_3_4.rspec
- rubyPackages_3_4.rspec-core
- rubyPackages_3_4.rspec-expectations
- rubyPackages_3_4.rspec-mocks
- rubyPackages_3_4.rspec-support
- rubyPackages_3_4.rubocop
- rubyPackages_3_4.rubocop-ast
- rubyPackages_3_4.rubocop-performance
- rubyPackages_3_4.ruby-graphviz
- rubyPackages_3_4.ruby-keychain
- rubyPackages_3_4.ruby-libvirt
- rubyPackages_3_4.ruby-lsp
- rubyPackages_3_4.ruby-progressbar
- rubyPackages_3_4.ruby-terminfo
- rubyPackages_3_4.ruby-vips
- rubyPackages_3_4.ruby2_keywords
- rubyPackages_3_4.ruby2ruby
- rubyPackages_3_4.ruby_parser
- rubyPackages_3_4.rubyserial
- rubyPackages_3_4.rubyzip
- rubyPackages_3_4.rugged
- rubyPackages_3_4.safe_yaml
- rubyPackages_3_4.sass
- rubyPackages_3_4.sass-listen
- rubyPackages_3_4.sassc
- rubyPackages_3_4.sawyer
- rubyPackages_3_4.scrypt
- rubyPackages_3_4.seccomp-tools
- rubyPackages_3_4.semian
- rubyPackages_3_4.sequel
- rubyPackages_3_4.sequel_pg
- rubyPackages_3_4.sexp_processor
- rubyPackages_3_4.simplecov
- rubyPackages_3_4.simplecov-html
- rubyPackages_3_4.simplecov_json_formatter
- rubyPackages_3_4.simpleidn
- rubyPackages_3_4.sinatra
- rubyPackages_3_4.slather
- rubyPackages_3_4.slop
- rubyPackages_3_4.snappy
- rubyPackages_3_4.snmp
- rubyPackages_3_4.solargraph
- rubyPackages_3_4.sorbet-runtime
- rubyPackages_3_4.sqlite3
- rubyPackages_3_4.standard
- rubyPackages_3_4.standard-custom
- rubyPackages_3_4.standard-performance
- rubyPackages_3_4.stringio
- rubyPackages_3_4.syntax_tree
- rubyPackages_3_4.syntax_tree-haml
- rubyPackages_3_4.syntax_tree-rbs
- rubyPackages_3_4.taglib-ruby
- rubyPackages_3_4.temple
- rubyPackages_3_4.terminal-table
- rubyPackages_3_4.thor
- rubyPackages_3_4.thrift
- rubyPackages_3_4.tilt
- rubyPackages_3_4.timeout
- rubyPackages_3_4.tiny_tds
- rubyPackages_3_4.treetop
- rubyPackages_3_4.tty-color
- rubyPackages_3_4.tty-command
- rubyPackages_3_4.tty-option
- rubyPackages_3_4.typhoeus
- rubyPackages_3_4.tzinfo
- rubyPackages_3_4.uglifier
- rubyPackages_3_4.unf
- rubyPackages_3_4.unf_ext
- rubyPackages_3_4.unicode-blocks
- rubyPackages_3_4.unicode-display_width
- rubyPackages_3_4.unicode-name
- rubyPackages_3_4.unicode-scripts
- rubyPackages_3_4.unicode-types
- rubyPackages_3_4.uri
- rubyPackages_3_4.webmention
- rubyPackages_3_4.webrick
- rubyPackages_3_4.websocket-driver
- rubyPackages_3_4.websocket-extensions
- rubyPackages_3_4.whois
- rubyPackages_3_4.xcodeproj
- rubyPackages_3_4.xctasks
- rubyPackages_3_4.yard
- rubyPackages_3_4.zeitwerk
- rubyPackages_3_4.zookeeper
- ruby_3_4
- ruby_3_4.devdoc

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- rubyPackages_3_4.libv8
- rubyPackages_3_4.ovirt-engine-sdk

  :x: 1 package failed to build:

- rubyPackages_3_4.uuid4r

  :white_check_mark: 385 packages built:

- rubyPackages_3_4.actioncable
- rubyPackages_3_4.actionmailbox
- rubyPackages_3_4.actionmailer
- rubyPackages_3_4.actionpack
- rubyPackages_3_4.actiontext
- rubyPackages_3_4.actionview
- rubyPackages_3_4.activejob
- rubyPackages_3_4.activemodel
- rubyPackages_3_4.activerecord
- rubyPackages_3_4.activestorage
- rubyPackages_3_4.activesupport
- rubyPackages_3_4.addressable
- rubyPackages_3_4.ansi
- rubyPackages_3_4.ast
- rubyPackages_3_4.atk
- rubyPackages_3_4.awesome_print
- rubyPackages_3_4.backport
- rubyPackages_3_4.bacon
- rubyPackages_3_4.base64
- rubyPackages_3_4.benchmark
- rubyPackages_3_4.bigdecimal
- rubyPackages_3_4.bindata
- rubyPackages_3_4.builder
- rubyPackages_3_4.byebug
- rubyPackages_3_4.cairo
- rubyPackages_3_4.cairo-gobject
- rubyPackages_3_4.camping
- rubyPackages_3_4.certified
- rubyPackages_3_4.charlock_holmes
- rubyPackages_3_4.claide
- rubyPackages_3_4.clamp
- rubyPackages_3_4.cld3
- rubyPackages_3_4.cocoapods
- rubyPackages_3_4.cocoapods-acknowledgements
- rubyPackages_3_4.cocoapods-art
- rubyPackages_3_4.cocoapods-browser
- rubyPackages_3_4.cocoapods-clean
- rubyPackages_3_4.cocoapods-clean_build_phases_scripts
- rubyPackages_3_4.cocoapods-coverage
- rubyPackages_3_4.cocoapods-deintegrate
- rubyPackages_3_4.cocoapods-dependencies
- rubyPackages_3_4.cocoapods-deploy
- rubyPackages_3_4.cocoapods-disable-podfile-validations
- rubyPackages_3_4.cocoapods-downloader
- rubyPackages_3_4.cocoapods-expert-difficulty
- rubyPackages_3_4.standard-performance
- rubyPackages_3_4.stringio
- rubyPackages_3_4.syntax_tree
- rubyPackages_3_4.syntax_tree-haml
- rubyPackages_3_4.syntax_tree-rbs
- rubyPackages_3_4.taglib-ruby
- rubyPackages_3_4.temple
- rubyPackages_3_4.terminal-table
- rubyPackages_3_4.thor
- rubyPackages_3_4.thrift
- rubyPackages_3_4.tilt
- rubyPackages_3_4.timeout
- rubyPackages_3_4.tiny_tds
- rubyPackages_3_4.treetop
- rubyPackages_3_4.tty-color
- rubyPackages_3_4.tty-command
- rubyPackages_3_4.tty-option
- rubyPackages_3_4.typhoeus
- rubyPackages_3_4.tzinfo
- rubyPackages_3_4.uglifier
- rubyPackages_3_4.unf
- rubyPackages_3_4.unf_ext
- rubyPackages_3_4.unicode-blocks
- rubyPackages_3_4.unicode-display_width
- rubyPackages_3_4.unicode-name
- rubyPackages_3_4.unicode-scripts
- rubyPackages_3_4.unicode-types
- rubyPackages_3_4.uri
- rubyPackages_3_4.webmention
- rubyPackages_3_4.webrick
- rubyPackages_3_4.websocket-driver
- rubyPackages_3_4.websocket-extensions
- rubyPackages_3_4.whois
- rubyPackages_3_4.xcodeproj
- rubyPackages_3_4.xctasks
- rubyPackages_3_4.yard
- rubyPackages_3_4.zeitwerk
- rubyPackages_3_4.zookeeper
- ruby_3_4
- ruby_3_4.devdoc

---

rubyPackages_3_4.ovirt-engine-sdk on x86_64-linux
```
error: builder for '/nix/store/xfrkhkwcy5axnmx3q3risjqj8i2pzfyk-ruby3.4-ovirt-engine-sdk-4.6.0.drv' failed with exit code 1;
       last 25 log lines:
       > ov_http_client.c:983:8: warning: 'CURLOPT_PUT' is deprecated: since 7.12.1. Use CURLOPT_UPLOAD [-Wdeprecated-declarations]
       >   983 |        curl_easy_setopt(handle, CURLOPT_PUT, 1L);
       >       |        ^~~~~~~~~~~~~~~~
       > In file included from ov_http_client.c:21:
       > /nix/store/g26bs63hz87c9s3sg0v42d6d8gjk36qw-curl-8.11.0-dev/include/curl/curl.h:1294:3: note: declared here
       >  1294 |   CURLOPTDEPRECATED(CURLOPT_PUT, CURLOPTTYPE_LONG, 54,
       >       |   ^~~~~~~~~~~~~~~~~
       > ov_http_client.c:1009:47: error: passing argument 2 of 'rb_hash_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
       >  1009 |         rb_hash_foreach(request_ptr->headers, ov_http_client_add_header, (VALUE) headers);
       >       |                                               ^~~~~~~~~~~~~~~~~~~~~~~~~
       >       |                                               |
       >       |                                               int (*)(VALUE,  VALUE,  struct curl_slist **) {aka int (*)(long unsigned int,  long unsigned int,  struct curl_slist **)}
       > In file included from /nix/store/lmfq7mn710jknr40ik46yf759jras0s3-ruby-3.4.1/include/ruby-3.4.0/ruby/internal/scan_args.h:37,
       >                  from /nix/store/lmfq7mn710jknr40ik46yf759jras0s3-ruby-3.4.1/include/ruby-3.4.0/ruby/ruby.h:46,
       >                  from /nix/store/lmfq7mn710jknr40ik46yf759jras0s3-ruby-3.4.1/include/ruby-3.4.0/ruby.h:38,
       >                  from ov_http_client.c:17:
       > /nix/store/lmfq7mn710jknr40ik46yf759jras0s3-ruby-3.4.1/include/ruby-3.4.0/ruby/internal/intern/hash.h:83:40: note: expected 'int (*)(VALUE,  VALUE,  VALUE)' {aka 'int (*)(long unsigned int,  long unsigned int,  long unsigned int)'} but argument is of type 'int (*)(VALUE,  VALUE,  struct curl_slist **)' {aka 'int (*)(long unsigned int,  long unsigned int,  struct curl_slist **)'}
       >    83 | void rb_hash_foreach(VALUE hash, int (*func)(VALUE key, VALUE val, VALUE arg), VALUE arg);
       >       |                                  ~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make: *** [Makefile:251: ov_http_client.o] Error 1
       >
       > make failed, exit code 2
       >
       > Gem files will remain installed in /nix/store/nz187i8flyx4d1pvr81db52a09wn7k0p-ruby3.4-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.4.0/gems/ovirt-engine-sdk-4.6.0 for inspection.
       > Results logged to /nix/store/nz187i8flyx4d1pvr81db52a09wn7k0p-ruby3.4-ovirt-engine-sdk-4.6.0/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/ovirt-engine-sdk-4.6.0/gem_make.out
       For full logs, run 'nix log /nix/store/xfrkhkwcy5axnmx3q3risjqj8i2pzfyk-ruby3.4-ovirt-engine-sdk-4.6.0.drv'.
```
rubyPackages_3_4.prism on x86_64-linux
```
building '/nix/store/54rj7s44bh0ic97v2lxy883hwkk7kpx7-ruby3.4-prism-0.24.0.drv'...
error: builder for '/nix/store/54rj7s44bh0ic97v2lxy883hwkk7kpx7-ruby3.4-prism-0.24.0.drv' failed with exit code 1;
       last 25 log lines:
       >   --with-opt-include=${opt-dir}/include
       >  --without-opt-include
       >  --with-opt-lib=${opt-dir}/lib
       >  --without-opt-lib
       >      --with-make-prog
       >       --without-make-prog
       >    --srcdir=.
       >     --curdir
       >       --ruby=/nix/store/lmfq7mn710jknr40ik46yf759jras0s3-ruby-3.4.1/bin/$(RUBY_BASE_NAME)
       >    --enable-debug-mode-build
       >      --disable-debug-mode-build
       > extconf.rb:41:in 'Kernel#system': Command failed with exit 2: make (RuntimeError)
       >  from extconf.rb:41:in 'block in Object#make'
       >   from extconf.rb:40:in 'Dir.chdir'
       >      from extconf.rb:40:in 'Object#make'
       >    from extconf.rb:92:in '<main>'
       >
       > To see why this extension failed to compile, please check the mkmf.log which can be found here:
       >
       >   /nix/store/1qpd4n3mjqcgfsy4jg72qp5rd2raams2-ruby3.4-prism-0.24.0/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/prism-0.24.0/mkmf.log
       >
       > extconf failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/1qpd4n3mjqcgfsy4jg72qp5rd2raams2-ruby3.4-prism-0.24.0/lib/ruby/gems/3.4.0/gems/prism-0.24.0 for inspection.
       > Results logged to /nix/store/1qpd4n3mjqcgfsy4jg72qp5rd2raams2-ruby3.4-prism-0.24.0/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/prism-0.24.0/gem_make.out
       For full logs, run 'nix log /nix/store/54rj7s44bh0ic97v2lxy883hwkk7kpx7-ruby3.4-prism-0.24.0.drv'.
```
rubyPackages_3_4.ruby-lsp on x86_64-linux
```
error: 1 dependencies of derivation '/nix/store/kcg3dp483mcmf36v7x0l9ngiqz1s2qfm-ruby3.4-ruby-lsp-0.15.0.drv' failed to build
```
rubyPackages_3_4.scrypt on x86_64-linux
```
building '/nix/store/s5ln6f9za9gl3jzk1faywgxrm3ymx0k8-ruby3.4-scrypt-3.0.7.drv'...
error: builder for '/nix/store/s5ln6f9za9gl3jzk1faywgxrm3ymx0k8-ruby3.4-scrypt-3.0.7.drv' failed with exit code 1;
       last 25 log lines:
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/memlimit.o -c ./memlimit.c
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/insecure_memzero.o -c ./insecure_memzero.c
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/scrypt_ext.o -c ./scrypt_ext.c
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/crypto_scrypt_smix.o -c ./crypto_scrypt_smix.c
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/scryptenc_cpuperf.o -c ./scryptenc_cpuperf.c
       > gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/sha256.o -c ./sha256.c
       > ./warnp.c: In function 'warnp_setprogname':
       > ./warnp.c:39:16: error: implicit declaration of function 'strdup'; did you mean 'strcmp'? [-Wimplicit-function-declaration]
       >    39 |         name = strdup(p);
       >       |                ^~~~~~
       >       |                strcmp
       > ./warnp.c:39:14: error: assignment to 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
       >    39 |         name = strdup(p);
       >       |              ^
       > rake aborted!
       > Command failed with status (1): [gcc -fexceptions -O -fno-omit-frame-pointer -fno-strict-aliasing -Wall -std\=c99 -msse -msse2 -D_POSIX_C_SOURCE\=199309L -fPIC -o x86_64-linux/warnp.o -c ./warnp.c]
       > /nix/store/rpmdhvzazd2n2mvd2xj8522x1z1f9n84-ruby3.4-ffi-compiler-1.3.2/lib/ruby/gems/3.4.0/gems/ffi-compiler-1.3.2/lib/ffi-compiler/compile_task.rb:160:in 'block (2 levels) in FFI::Compiler::CompileTask#define_task!'
       > /nix/store/rpmdhvzazd2n2mvd2xj8522x1z1f9n84-ruby3.4-ffi-compiler-1.3.2/lib/ruby/gems/3.4.0/gems/ffi-compiler-1.3.2/lib/ffi-compiler/multi_file_task.rb:24:in 'FFI::Compiler::MultiFileTask#invoke_with_call_chain'
       > Tasks: TOP => default => x86_64-linux/libscrypt_ext.so => x86_64-linux/warnp.o
       > (See full trace by running task with --trace)
       >
       > rake failed, exit code 1
       >
       > Gem files will remain installed in /nix/store/hwrzk54yg6q372p1i98gjq7ggxh9ij1r-ruby3.4-scrypt-3.0.7/lib/ruby/gems/3.4.0/gems/scrypt-3.0.7 for inspection.
       > Results logged to /nix/store/hwrzk54yg6q372p1i98gjq7ggxh9ij1r-ruby3.4-scrypt-3.0.7/lib/ruby/gems/3.4.0/extensions/x86_64-linux/3.4.0/scrypt-3.0.7/gem_make.out
       For full logs, run 'nix log /nix/store/s5ln6f9za9gl3jzk1faywgxrm3ymx0k8-ruby3.4-scrypt-3.0.7.drv'.
```
rubyPackages_3_4.uuid4r on x86_64-darwin
```
error: builder for '/nix/store/p45daw3asfkhid7vcpcwkp2895dr8wl5-libossp-uuid-1.6.2.drv' failed with exit code 2;
       last 25 log lines:
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_mac.c  -fno-common -DPIC -o .libs/uuid_mac.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_time.c  -fno-common -DPIC -o .libs/uuid_time.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui64.c  -fno-common -DPIC -o .libs/uuid_ui64.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui128.c  -fno-common -DPIC -o .libs/uuid_ui128.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_str.c  -fno-common -DPIC -o .libs/uuid_str.o
       > uuid_str.c:699:5: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   699 |     va_copy(ap_tmp, ap);
       >       |     ^
       > ./config.h:212:23: note: expanded from macro 'va_copy'
       >   212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
       >       |                       ^
       > ./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
       >   217 | #define __VA_COPY_USE __VA_COPY_USE_yes
       >       |                       ^
       > uuid_str.c:738:9: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   738 |         va_copy(ap_tmp, ap);
       >       |         ^
       > ./config.h:212:23: note: expanded from macro 'va_copy'
       >   212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
       >       |                       ^
       > ./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
       >   217 | #define __VA_COPY_USE __VA_COPY_USE_yes
       >       |                       ^
       > 2 errors generated.
       > make: *** [Makefile:109: uuid_str.lo] Error 1
       For full logs, run 'nix log /nix/store/p45daw3asfkhid7vcpcwkp2895dr8wl5-libossp-uuid-1.6.2.drv'.
error: 1 dependencies of derivation '/nix/store/bbpgya8q4sn6vpb1gpivh1wx8m6b4wva-ruby3.4-uuid4r-0.2.0.drv' failed to build
```
rubyPackages_3_4.uuid4r on aarch64-darwin
```
building '/nix/store/fkanlgxa5zwzk4kpbfx3w7w4x17dpf2h-ruby-3.4.1.drv'...
error: builder for '/nix/store/qa13gjs8jgfgqvlz50hm6dga9v82kw0v-libossp-uuid-1.6.2.drv' failed with exit code 2;
       last 25 log lines:
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_mac.c  -fno-common -DPIC -o .libs/uuid_mac.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_time.c  -fno-common -DPIC -o .libs/uuid_time.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui64.c  -fno-common -DPIC -o .libs/uuid_ui64.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_ui128.c  -fno-common -DPIC -o .libs/uuid_ui128.o
       > libtool: compile:  clang -I. -I. -DHAVE_CONFIG_H -O2 -pipe -c uuid_str.c  -fno-common -DPIC -o .libs/uuid_str.o
       > uuid_str.c:699:5: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   699 |     va_copy(ap_tmp, ap);
       >       |     ^
       > ./config.h:212:23: note: expanded from macro 'va_copy'
       >   212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
       >       |                       ^
       > ./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
       >   217 | #define __VA_COPY_USE __VA_COPY_USE_yes
       >       |                       ^
       > uuid_str.c:738:9: error: call to undeclared function '__VA_COPY_USE_yes'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >   738 |         va_copy(ap_tmp, ap);
       >       |         ^
       > ./config.h:212:23: note: expanded from macro 'va_copy'
       >   212 | #define va_copy(d, s) __VA_COPY_USE(d, s)
       >       |                       ^
       > ./config.h:217:23: note: expanded from macro '__VA_COPY_USE'
       >   217 | #define __VA_COPY_USE __VA_COPY_USE_yes
       >       |                       ^
       > 2 errors generated.
       > make: *** [Makefile:109: uuid_str.lo] Error 1
       For full logs, run 'nix log /nix/store/qa13gjs8jgfgqvlz50hm6dga9v82kw0v-libossp-uuid-1.6.2.drv'.
error: 1 dependencies of derivation '/nix/store/w5lpnjh3v70kcyg1bq7jahrdixqd0i5g-ruby3.4-uuid4r-0.2.0.drv' failed to build
```
