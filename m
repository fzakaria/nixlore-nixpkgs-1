From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File collision: $out/LICENSE.txt of graalvm-ce and visualvm
Date: Wed, 02 Oct 2024 10:36:27 +0000
Message-ID: <345907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345907
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

System configuration fails to build when both packages are being installed

### Steps To Reproduce

Steps to reproduce the behavior:

1. Have `graalvm-ce` and `visualvm` installed
2. Rebuild

### Expected behavior

No Errors

### Screenshots

n/a

### Additional context
```
       last 1 log lines:
       > error: collision between `/nix/store/jcgwhvzay6j52r8gy2jv7in0v8vcf1ms-graalvm-ce-23.0.0/LICENSE.txt' and `/nix/store/kx6qx8jj3z929gqwbplw1j3iw40lqyx9-visualvm-2.1.10/LICENSE.txt'
       For full logs, run 'nix log /nix/store/zbnnzhh1jis34zv07j11p68vzn4jf5zg-home-manager-path.drv'.
```
### Notify maintainers

GraalVM-CE: @bennyandresen @hlolli @glittershark @babariviere @ericdallo @thiagokokada

VisualVM: @michalrus @moaxcp

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1-cachyos, NixOS, 24.11 (Vicuna), 24.11.20240929.06cf0e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/r2hk87rfvc5fpfbl2bj64a3x7mcq9f6c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345907
