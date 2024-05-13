From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rubyPackages=5F3=5F{2,3}.nokogiri:_add_libxml2_?= =?utf-8?q?to_darwin_buildInputs;_u=E2=80=A6?=
Date: Mon, 13 May 2024 12:08:19 +0000
Message-ID: <311331.c2107403918@nixpkgs.nixlore.dev>
In-Reply-To: <311331@nixpkgs.nixlore.dev>
References: <311331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311331#issuecomment-2107403918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- phonemizer
- phonemizer.dist
- python311Packages.phonemizer
- python311Packages.phonemizer.dist
- python312Packages.phonemizer
- python312Packages.phonemizer.dist

  26 packages failed to build:

- armitage
- asciidoctor-with-extensions
- bupstash
- cewl
- cpcfs
- fluentd
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- metasploit
- mikutter
- mpdcron
- msfpc
- piper-phonemize
- piper-tts
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
- ronin
- shopify-cli
- showoff
- social-engineer-toolkit
- terraspace
- wpscan

  115 packages built:

- actionlint
- alttab
- asn
- atinout
- automirror
- bash-preexec
- bats
- blogc
- cargo-update
- chickenPackages_5.chickenEggs.espeak
- ekho
- espeak
- flock
- focus-stack
- geteltorito
- gollum
- gruut (python311Packages.gruut)
- gruut-ipa (python311Packages.gruut-ipa)
- gruut-ipa.dist (python311Packages.gruut-ipa.dist)
- gruut.dist (python311Packages.gruut.dist)
- html-proofer
- httplz
- ipcalc
- jekyll
- jsonnet
- jsonnet.doc
- licensee
- locate-dominating-file
- mailcatcher
- packcc
- python312Packages.gruut
- python312Packages.gruut-ipa
- python312Packages.gruut-ipa.dist
- python312Packages.gruut.dist
- ronn
- roundup
- rubyPackages.actioncable
- rubyPackages.actionmailbox
- rubyPackages.actionmailer
- rubyPackages.actionpack
- rubyPackages.actiontext
- rubyPackages.actionview
- rubyPackages.activestorage
- rubyPackages.github-pages
- rubyPackages.html-pipeline
- rubyPackages.indieweb-endpoints
- rubyPackages.jbuilder
- rubyPackages.jekyll-mentions
- rubyPackages.jekyll-spaceship
- rubyPackages.jekyll-webmention_io
- rubyPackages.jemoji
- rubyPackages.loofah
- rubyPackages.nokogiri
- rubyPackages.rails
- rubyPackages.rails-dom-testing
- rubyPackages.rails-html-sanitizer
- rubyPackages.railties
- rubyPackages.reverse_markdown
- rubyPackages.solargraph
- rubyPackages.webmention
- rubyPackages_3_2.actioncable
- rubyPackages_3_2.actionmailbox
- rubyPackages_3_2.actionmailer
- rubyPackages_3_2.actionpack
- rubyPackages_3_2.actiontext
- rubyPackages_3_2.actionview
- rubyPackages_3_2.activestorage
- rubyPackages_3_2.github-pages
- rubyPackages_3_2.html-pipeline
- rubyPackages_3_2.indieweb-endpoints
- rubyPackages_3_2.jbuilder
- rubyPackages_3_2.jekyll-mentions
- rubyPackages_3_2.jekyll-spaceship
- rubyPackages_3_2.jekyll-webmention_io
- rubyPackages_3_2.jemoji
- rubyPackages_3_2.loofah
- rubyPackages_3_2.nokogiri
- rubyPackages_3_2.rails
- rubyPackages_3_2.rails-dom-testing
- rubyPackages_3_2.rails-html-sanitizer
- rubyPackages_3_2.railties
- rubyPackages_3_2.reverse_markdown
- rubyPackages_3_2.solargraph
- rubyPackages_3_2.webmention
- rubyPackages_3_3.actioncable
- rubyPackages_3_3.actionmailbox
- rubyPackages_3_3.actionmailer
- rubyPackages_3_3.actionpack
- rubyPackages_3_3.actiontext
- rubyPackages_3_3.actionview
- rubyPackages_3_3.activestorage
- rubyPackages_3_3.github-pages
- rubyPackages_3_3.html-pipeline
- rubyPackages_3_3.indieweb-endpoints
- rubyPackages_3_3.jbuilder
- rubyPackages_3_3.jekyll-mentions
- rubyPackages_3_3.jekyll-spaceship
- rubyPackages_3_3.jekyll-webmention_io
- rubyPackages_3_3.jemoji
- rubyPackages_3_3.loofah
- rubyPackages_3_3.nokogiri
- rubyPackages_3_3.rails
- rubyPackages_3_3.rails-dom-testing
- rubyPackages_3_3.rails-html-sanitizer
- rubyPackages_3_3.railties
- rubyPackages_3_3.reverse_markdown
- rubyPackages_3_3.solargraph
- rubyPackages_3_3.webmention
- sbomnix
- sbomnix.dist
- termimage
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man

all failures except for `python31{1,2}Packages.piper-phonemize` are old. and `python31{1,2}Packages.piper-phonemize` fails due to onnxruntime failing https://hydra.nixos.org/build/259326541

failures inspected via:
```
nix-shell -p hydra-check --run hydra-check --short --arch x86_64-darwin --json --channel master armitage asciidoctor-with-extensions bupstash cewl cpcfs fluentd kicadAddons.kikit kicadAddons.kikit-library kikit metasploit mikutter mpdcron msfpc piper-phonemize piper-tts python311Packages.piper-phonemize python312Packages.piper-phonemize ronin shopify-cli showoff social-engineer-toolkit terraspace wpscan|jq
```
