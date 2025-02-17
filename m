From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: age-plugin-se
Date: Mon, 17 Feb 2025 17:32:26 +0000
Message-ID: <382877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382877
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

Hey,

We already have age-plugin-yubikey available in nixpkgs but the package `age-plugin-se` which provides keys which use Apples Secure Enclave co-processor is missing.

Here's the installation formula from homebrew: https://github.com/Homebrew/homebrew-core/blob/a2abb29891dfa464594a3f1d538489adfcd09e31/Formula/a/age-plugin-se.rb

I haven't yet created any nix packages but would be happy to learn how to.

I assume this package will mostly be used with nix-darwin.

### Upstream homepage

https://github.com/remko/age-plugin-se

### Source URL

https://github.com/remko/age-plugin-se

### License

MIT

### Platforms

x86_64-darwin, aarch64-darwin

### Additional context

There was earlier attempt to add this as direct binary download in: https://github.com/NixOS/nixpkgs/pull/267420

This was not merged since it didn't build directly from the source.

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382877
