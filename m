From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox-devedition-unwrapped
Date: Sat, 24 Feb 2024 15:57:27 +0000
Message-ID: <291179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291179
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

https://hydra.nixos.org/build/250600030

### Build log
https://cache.nixos.org/log/lb5ms6aad4sh57nclp3qpa03b9yqckr2-firefox-devedition-unwrapped-124.0b2.drv

### Additional context

Not sure if this is the right issue type, but the hydra job for `firefox-devedition-unwrapped` timed out around 24 hours ago, can someone restart it? Also, should something be done about the timeout length? It looks like that it was in the middle of a normal build process, before hydra decided that it has timed out.

### Notify maintainers

@jopejoe1

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240220.526d051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/bjjfp9f2342bim734yyy498gvwxi301i-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291179
