From: "talhaHavadar" <talhaHavadar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdwire: init at 0.2.3-unstable-2025-04-24
Date: Thu, 24 Apr 2025 10:23:39 +0000
Message-ID: <401393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401393
X-GitHub-Login: talhaHavadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged latest available version of "sdwire" application which controls SDWire devices both legacy and new.

Products are listed here: https://badgerd.nl/
And here is the upstream source which describes the usage of the package as well: https://github.com/Badger-Embedded/sdwire-cli

## Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
```
$ ./result/bin/sdwire list
Serial                  Product Info            Block Dev
bdgrd_sdwirec_303       [sd-wire::SRPOL]        /dev/sda
```
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401393
base-commit: 7587a3c7a146af77c854efe10d4a882f4d40f2a5
