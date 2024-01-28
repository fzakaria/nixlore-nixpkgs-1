From: "madsbv" <madsbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wordnet
Date: Sun, 28 Jan 2024 20:02:35 +0000
Message-ID: <284604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284604
X-GitHub-Login: madsbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build wordnet on nixos-unstable

### Build log

Full build log:
https://gist.github.com/madsbv/387fc8b0daebca624181eb1b64ce7d82

### Additional context

I can build wordnet from source manually with gcc. It looks like nix builds it with clang, which errors.

### Notify maintainers

@wegank @trofi 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/j8j4iznlj9dinlnyaziayfhgyq6z1fcq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284604
