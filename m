From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.ffmpeg-python on Darwin
Date: Fri, 24 Nov 2023 19:51:05 +0000
Message-ID: <269705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269705
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `python311Packages.ffmpeg-python` on Darwin.

### Build log

https://hydra.nixos.org/build/241735319/nixlog/2

### Additional context

I first noticed this after the r128gain build (which depends on ffmpeg-python) broke ([Hydra link](https://hydra.nixos.org/build/241735319)). [This](https://hydra.nixos.org/build/241703607) is the first failure on Hydra.

### Notify maintainers

@AluisioASG

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/4h9p842jkjfmj2sm5i7s6pbnachinay7-source`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269705
