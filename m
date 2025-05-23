From: "TYTheBeast" <TYTheBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: vodozemac
Date: Fri, 23 May 2025 22:28:12 +0000
Message-ID: <410331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410331
X-GitHub-Login: TYTheBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Package Request for Nixpkgs: vodozemac

    <picture>
      <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-homepage/main/public/logo/nixos-hires.png">
      <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/master/logo/nixos-white.png">
      https://raw.githubusercontent.com/NixOS/nixos-homepage/main/public/logo/nixos-hires.png
    </picture>
   <https://nixos.org>

---

## Describe the package
Vodozemac is a pure Rust implementation of the Olm and Megolm cryptographic ratchets, designed as a modern alternative to the libolm cryptographic library, which is used for end-to-end encryption in Matrix. In addition to the Olm and Megolm ratchets, vodozemac provides additional cryptographic features useful for developing Matrix clients.

## Upstream homepage
https://github.com/matrix-org/vodozemac

## Source URL
https://github.com/matrix-org/vodozemac

## License
Apache License 2.0

## Platforms

- [x] x86_64-linux
- [x] aarch64-linux
- [x] x86_64-darwin
- [x] aarch64-darwin
- [ ] Exotic (please specify below)

## Additional context
Vodozemac is the officially recommended replacement for libolm, which was formally deprecated by Matrix.org (as announced in August 2024). This Rust library should be included in nixpkgs in order to allow for derivations of Matrix clients to use it, but most importantly so that we can put an end to libolm on nixpkgs for good.

## Assertions

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

---

# Thank you for helping improve Nixpkgs!

---

## For this package's maintainers

Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410331
