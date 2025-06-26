From: "pfassina" <pfassina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_carapace_1.3.2_=E2=86=92_1.3.3?=
Date: Thu, 26 Jun 2025 23:45:34 +0000
Message-ID: <420375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420375
X-GitHub-Login: pfassina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Package name

carapace

### Upstream version

1.8.3

### Nixpkgs version

1.3.2

### Changelog

_No response_

### Additional context

The nushell package is ahead of the carapace package, and there were some breaking changes that require carapace to be >= 1.3.3 to work.

Here is the related error:
```rust
nix on  master [⇕] took 17s 
➜ nu
carapace-bin 1.3.2
Warning: nu::shell::deprecated

  × Behavior deprecated.
    ╭─[/nix/store/hqdss2j0c22gxbrh5dqrmpk18fqh8j7v-carapace-nushell-config.nu:27:11]
 26 │ | default true enable
 27 │ | default $carapace_completer completer)
    ·           ─────────┬─────────
    ·                    ╰─┤ re-run carapace init with version v1.3.3 or later
    ·                      │ or, change this to `{ $carapace_completer }`
 28 │ 
    ╰────
  help: Since 0.105.0, closure literals passed to default are lazily evaluated, rather than returned as a value.
        In a future release, closures passed by variable will also be lazily evaluated.
```

### Notify maintainers

@mimame 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420375
