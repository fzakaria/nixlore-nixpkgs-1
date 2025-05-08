From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: config.allowNonSource
Date: Thu, 08 May 2025 10:10:18 +0000
Message-ID: <405184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405184
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

`allowNonSource` and `allowNonSourcePredicate` nixpkgs config options are not documented anywhere. They should probably be mentioned in the [Global configuration > `config` Options Reference](https://nixos.org/manual/nixpkgs/stable/#sec-config-options-reference) and [Meta-attributes > Source provenance](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance) sections of the Nixpkgs Reference Manual.

If my understanding is correct, the "`config` Options Reference" section is generated from `/pkgs/top-level/config.nix` and the "Source provenance" section is just a static document `/doc/stdenv/meta.chapter.md`.

Also, it is a bit weird that the contents of `config.nix` are seemingly not validated. It seems that there is `config.warnUndeclaredOptions`, but it is set to `false` by default. Perhaps, we should enable it by default?

### Notify maintainers

@risicle @eclairevoyant

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405184
