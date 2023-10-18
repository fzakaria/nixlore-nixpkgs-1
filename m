From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python3Packages.flask-security-too: 5.1.2 -> 5.3.1
Date: Wed, 18 Oct 2023 12:29:56 +0000
Message-ID: <261821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261821
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update of flask-security-too to 5.3.1 and the corresponding requirements.

- `flask-mongoengine`: Update to a specific revision, since no new tag has been released since 2020. See also https://github.com/MongoEngine/flask-mongoengine/issues/525
- `mongoengine` [diff](https://github.com/MongoEngine/mongoengine/compare/v0.26.0...v0.27.0) and [Changelog](https://mongoengine-odm.readthedocs.io/changelog.html#changes-in-0-27-0)
- `werkzeug`: [Changelog](https://werkzeug.palletsprojects.com/en/2.3.x/changes/#version-2-3-3)
- `pymongo`: [Changelog](https://pymongo.readthedocs.io/en/stable/changelog.html#changes-in-version-4-5)
- `blinker`: [Changelog](https://blinker.readthedocs.io/en/stable/#version-1-6-2)
- `flask-login`: No new release tag since 2022. There are important PR's merged on master, which are required for compatibility (e.g. https://github.com/maxcountryman/flask-login/pull/778)
- `flask`: [Changelog](https://flask.palletsprojects.com/en/3.0.x/changes/#version-2-3-2)
- `flask-security-too`: [Changelog](https://github.com/Flask-Middleware/flask-security/blob/master/CHANGES.rst)

These cause a mass-rebuild. If needed this can be targeted at `staging`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261821
base-commit: 34db746ff9f9afef1fe5e2c2809807f79a3732fb
