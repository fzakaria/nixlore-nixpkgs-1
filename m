From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kanidm on 24.05
Date: Wed, 26 Jun 2024 08:27:16 +0000
Message-ID: <322598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322598
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build kanidm from the nixos-24.05 branch

### Build log

```
       [...]
       > thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
       > called `Option::unwrap()` on a `None` value
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > error: could not compile `kanidmd_lib` (lib)
       For full logs, run 'nix log /nix/store/ymg5qcqxi6q7llhq6hhl5sfa7y3f6xp5-kanidm-1.2.3.drv'.

```

### Additional context

N/A

### Notify maintainers

@adamcstephens  @erictapen @Flakebi 

### Metadata

nixpkgs https://github.com/NixOS/nixpkgs/commit/8572fec8e05e690cfb8941717f048d037f2b684e

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322598
