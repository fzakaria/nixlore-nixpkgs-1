From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Mon, 01 Apr 2024 14:24:31 +0000
Message-ID: <300703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Added new package [`cargo-information`](https://github.com/hi-rustin/cargo-information).
`cargo-information` is a tool for rust developers conveniently prints details about rust packages.

## Things done

Tested on NixOS:

```
nixpkgs on  init-cargo-information [+] took 11s
❯ : nix run .#cargo-information -- info redact
    Updating crates.io index
redact #secret #logging #pii #password #no_std
A simple library for keeping secrets out of logs.
version: 0.1.9
license: MIT/Apache-2.0
rust-version: 1.65
documentation: https://docs.rs/redact/
repository: https://github.com/eopb/redact
features:
  default = [std]
  std     = []
  fake    = [dep:fake, dep:rand]
  serde   = [dep:serde]
  zeroize = [dep:zeroize]
dependencies:
  fake@2.5
  rand@0.8
  serde@1.0
  zeroize@1.7
owners:
  eopb (Ethan Brierley)
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/300703
base-commit: fc9891b6d4d2276254599bfbb83f5b03b02f036c
