From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onnxruntime
Date: Sun, 21 Jan 2024 02:02:07 +0000
Message-ID: <282465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282465
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `git checkout 6bd1f8c6ffbb93c3e74ebcf2e80da070d9c1545f`
1. `nix-build -A onnxruntime`

### Build log

[gist link](https://gist.github.com/elizagamedev/1979aab39c765383c5fc54c7c6fa6e95)

### Additional context

N/A

### Notify maintainers

@jonringer @puffnfresh @ck3d @cbourjau 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.72, NixOS, 23.11 (Tapir), 23.11.20240115.b8dd8be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - channels(eliza): `""`
 - nixpkgs: `/nix/store/yy19v2dwb8ldphvia9smajvwv3ycx2c1-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282465
