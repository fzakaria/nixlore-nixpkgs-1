From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/99] treewide: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:28 +0000
Message-ID: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not scripted. I checked the build of the following packages:

Details
latex2mathml
luddite
mcstatus
papis
python312Packages.aws-secretsmanager-caching
python312Packages.clldutils
python312Packages.colorzero
python312Packages.configupdater
python312Packages.convertertools
python312Packages.csvw
python312Packages.dbus-next
python312Packages.demes
python312Packages.demesdraw
python312Packages.discovery30303
python312Packages.diskcache
python312Packages.django-markup
python312Packages.dramatiq
python312Packages.duecredit
python312Packages.elastic-transport
python312Packages.energyzero
python312Packages.flask-dramatiq
python312Packages.flit-gettext
python312Packages.flufl-i18n
python312Packages.fpdf2
python312Packages.freenub
python312Packages.git-url-parse
python312Packages.gpiozero
python312Packages.gridnet
python312Packages.h5io
python312Packages.httplib2
python312Packages.httpx-ws
python312Packages.ipfshttpclient
python312Packages.jproperties
python312Packages.jsonschema-spec
python312Packages.kasa-crypt
python312Packages.kiss-headers
python312Packages.knocki
python312Packages.kotsu
python312Packages.labelbox
python312Packages.langchain-aws
python312Packages.langchain-openai
python312Packages.latex2mathml
python312Packages.lcgit
python312Packages.lmfit
python312Packages.luddite
python312Packages.mcstatus
python312Packages.measurement
python312Packages.motioneye-client
python312Packages.mt-940
python312Packages.newick
python312Packages.nikola
python312Packages.omnikinverter
python312Packages.openapi-schema-validator
python312Packages.openapi-spec-validator
python312Packages.p1monitor
python312Packages.papis
python312Packages.pastedeploy
python312Packages.pathable
python312Packages.pilkit
python312Packages.polyline
python312Packages.portalocker
python312Packages.pot
python312Packages.pydash
python312Packages.pyecoforest
python312Packages.pyipp
python312Packages.pyloadapi
python312Packages.pymemcache
python312Packages.pypinyin
python312Packages.pyramid-jinja2
python312Packages.python-barcode
python312Packages.python-escpos
python312Packages.pythonfinder
python312Packages.python-lsp-jsonrpc
python312Packages.python-matter-server
python312Packages.python-opensky
python312Packages.python-stdnum
python312Packages.pyxnat
python312Packages.pyzerproc
python312Packages.ratelimit
python312Packages.respx
python312Packages.rokuecp
python312Packages.scikit-rf
python312Packages.segments
python312Packages.semver
python312Packages.sensor-state-data
python312Packages.shtab
python312Packages.simple-rest-client
python312Packages.sockio
python312Packages.sure
python312Packages.tablib
python312Packages.tailscale
python312Packages.texsoup
python312Packages.tld
python312Packages.unifi-discovery
python312Packages.usb-devices
python312Packages.vdirsyncer
python312Packages.warlock
python312Packages.watchdog
python312Packages.wordcloud
python313Packages.aws-secretsmanager-caching
python313Packages.colorzero
python313Packages.configupdater
python313Packages.convertertools
python313Packages.csvw
python313Packages.dbus-next
python313Packages.demes
python313Packages.demesdraw
python313Packages.discovery30303
python313Packages.dramatiq
python313Packages.duecredit
python313Packages.elastic-transport
python313Packages.energyzero
python313Packages.flask-dramatiq
python313Packages.flit-gettext
python313Packages.flufl-i18n
python313Packages.fpdf2
python313Packages.freenub
python313Packages.git-url-parse
python313Packages.gpiozero
python313Packages.gridnet
python313Packages.h5io
python313Packages.httpx-ws
python313Packages.ipfshttpclient
python313Packages.jproperties
python313Packages.jsonschema-spec
python313Packages.kasa-crypt
python313Packages.kiss-headers
python313Packages.knocki
python313Packages.kotsu
python313Packages.labelbox
python313Packages.latex2mathml
python313Packages.lcgit
python313Packages.lmfit
python313Packages.luddite
python313Packages.mcstatus
python313Packages.measurement
python313Packages.motioneye-client
python313Packages.mt-940
python313Packages.newick
python313Packages.omnikinverter
python313Packages.openapi-schema-validator
python313Packages.openapi-spec-validator
python313Packages.p1monitor
python313Packages.papis
python313Packages.pastedeploy
python313Packages.pathable
python313Packages.pilkit
python313Packages.polyline
python313Packages.portalocker
python313Packages.pot
python313Packages.pydash
python313Packages.pyecoforest
python313Packages.pyipp
python313Packages.pyloadapi
python313Packages.pymemcache
python313Packages.pypinyin
python313Packages.pyramid-jinja2
python313Packages.python-barcode
python313Packages.python-escpos
python313Packages.pythonfinder
python313Packages.python-lsp-jsonrpc
python313Packages.python-opensky
python313Packages.python-stdnum
python313Packages.pyxnat
python313Packages.pyzerproc
python313Packages.ratelimit
python313Packages.respx
python313Packages.rokuecp
python313Packages.scikit-rf
python313Packages.semver
python313Packages.sensor-state-data
python313Packages.shtab
python313Packages.simple-rest-client
python313Packages.sockio
python313Packages.sure
python313Packages.tablib
python313Packages.tailscale
python313Packages.texsoup
python313Packages.unifi-discovery
python313Packages.usb-devices
python313Packages.vdirsyncer
python313Packages.warlock
python313Packages.watchdog
python313Packages.wordcloud
python-matter-server
vdirsyncer

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413119
base-commit: bf7ba82f6871ee09ab69bab0d53685f6e479acf9
