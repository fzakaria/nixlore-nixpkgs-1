From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ruby 3.3 cross
Date: Thu, 10 Oct 2024 15:29:06 +0000
Message-ID: <347758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347758
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsCross.armv7l-hf-multiplatform.ruby

### Build log

```

[yuka@yuyu:~/proj/nixpkgs]$ nix build -f . pkgsCross.armv7l-hf-multiplatform.ruby
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: output '/nix/store/nfnr7qrlc9svwlm54w2h9p0spxy36jwb-ruby-armv7l-unknown-linux-gnueabihf-3.3.4' is not allowed to refer to the following paths:
         /nix/store/2hav806xs6x4hy1z1zln365qfwwn0hq6-ruby-3.3.4

```

### Additional context

The default ruby version was switched from 3.1 to 3.3 in #319558. ruby_3_1 still continues to cross-compile successfully.

### Notify maintainers

@raboof @JoeDupuis @manveru 

### Metadata

5633bcff0c6162b9e4b5f1264264611e950c8ec7 (nixos-unstable)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347758
