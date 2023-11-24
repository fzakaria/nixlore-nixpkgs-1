From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Fri, 24 Nov 2023 13:07:26 +0000
Message-ID: <269633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- python311Packages.pydantic: 1.10.12 -> 2.3.0
Diff: https://github.com/pydantic/pydantic/compare/refs/tags/v1.10.12...v2.3.0
Changelog: https://github.com/pydantic/pydantic/blob/v2.3.0/HISTORY.md

- python311Packages.versioningit: 2.2.0 -> 2.2.1
Changelog: https://versioningit.readthedocs.io/en/latest/changelog.html

- python311Packages.pydantic-settings: 2.0.3 -> 2.1.0
Diff: https://github.com/pydantic/pydantic-settings/compare/v2.0.3...v2.1.0

- python311Packages.fastapi: add optional-dependencies for pydantic 2

- python311Packages.kanidm: 0.0.3 -> 0.0.3-unstable-2023-08-23

- python311Packages.django-ninja: 0.22.2 -> 1.0.1
Diff: https://github.com/vitalik/django-ninja/compare/v0.22.2...v1.0.1
Changelog: https://github.com/vitalik/django-ninja/releases/tag/v1.0.1

- python311Packages.pythonfinder: 2.0.5 -> 2.0.6
Diff: https://github.com/sarugaku/pythonfinder/compare/refs/tags/2.0.5...2.0.6
Changelog: https://github.com/sarugaku/pythonfinder/blob/v2.0.6/CHANGELOG.rst

- stacs: pin pydantic<2

- python311Packages.pyaussiebb: 0.0.18 -> 0.1.1
Diff: https://github.com/yaleman/pyaussiebb/compare/refs/tags/v0.0.18...v0.1.1
Changelog: https://github.com/yaleman/pyaussiebb/blob/v0.1.1/CHANGELOG.md

- python311Packages.demetriek: apply a pydantic>=2 compatible patch

- python311Packages.aiopurpleair: 2022.12.1 -> 2023.10.0
Diff: https://github.com/bachya/aiopurpleair/compare/refs/tags/2022.12.1...2023.10.0
Changelog: https://github.com/bachya/aiopurpleair/releases/tag/2023.10.0

- python311Packages.aionotion: 2023.05.5 -> 2023.08.0
Diff: https://github.com/bachya/aionotion/compare/2023.05.5...2023.08.0
Changelog: https://github.com/bachya/aionotion/releases/tag/2023.08.0

- python311Packages.fastapi-mail: 1.3.1 -> 1.4.1
Diff: https://github.com/sabuhish/fastapi-mail/compare/refs/tags/1.3.1...1.4.1
Changelog: https://github.com/sabuhish/fastapi-mail/releases/tag/1.4.1

- python311Packages.rstcheck-core: 1.0.3 -> 1.2.0
Diff: https://github.com/rstcheck/rstcheck-core/compare/refs/tags/v1.0.3...v1.2.0
Changelog: https://github.com/rstcheck/rstcheck-core/blob/v1.2.0/CHANGELOG.md

- python311Packages.strawberry-graphql: fix test with pydantic>=2

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

## Eval reports
https://gist.github.com/natsukium/3d7429de0b016cf07492f3561331d002

## Known issue
- [x] cloudflare-dyndns.x86_64-linux
- [x] flare-floss.x86_64-linux
- [x] frigate.x86_64-linux
- [x] home-assistant-component-tests.lametric.x86_64-linux
- [x] home-assistant-component-tests.notion.x86_64-linux
- [x] home-assistant-component-tests.peco.x86_64-linux
- [x] home-assistant-component-tests.zwave_js.x86_64-linux
- [x] khoj.x86_64-linux
- [x] octoprint.x86_64-linux
- [x] python310Packages.qcs-api-client.x86_64-linux
- [x] python310Packages.sqlglot.x86_64-linux
- [ ] python311Packages.bentoml.x86_64-linux
- [ ] python311Packages.correctionlib.x86_64-linux
- [ ] python311Packages.dbt-semantic-interfaces https://github.com/dbt-labs/dbt-semantic-interfaces/issues/134
- [x] python311Packages.deepwave.x86_64-linux
- [ ] python311Packages.dependency-injector.x86_64-linux
- [ ] python311Packages.farm-haystack https://github.com/deepset-ai/haystack/issues/5304
- [ ] python311Packages.flask-security-too.x86_64-linux
- [ ] python311Packages.ha-mqtt-discoverable https://github.com/unixorn/ha-mqtt-discoverable/pull/141
- [ ] python311Packages.huum.x86_64-linux
- [ ] python311Packages.labelbox.x86_64-linux
- [x] python311Packages.linear_operator.x86_64-linux
- [ ] python311Packages.maison.x86_64-linux
- [x] python311Packages.pgmpy.x86_64-linux
- [ ] python311Packages.pycfmodel.x86_64-linux
- [x] python311Packages.pyngo https://github.com/yezz123/pyngo/issues/70
- [ ] python311Packages.pytraccar.x86_64-linux
- [ ] python311Packages.pytradfri https://github.com/home-assistant-libs/pytradfri/issues/720
- [x] python311Packages.radios.x86_64-linux https://github.com/NixOS/nixpkgs/pull/269821
- [ ] python311Packages.shazamio.x86_64-linux
- [ ] python311Packages.steamship https://github.com/steamship-core/python-client/issues/503
- [ ] python311Packages.withings-api.x86_64-linux
- [x] python311Packages.xbox-webapi.x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269633
base-commit: 79d28933c02e526ae3842f9dc0e70a0096896b5e
