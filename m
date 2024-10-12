From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-rebuild.tests.target-host
Date: Sat, 12 Oct 2024 07:23:47 +0000
Message-ID: <348043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348043
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nixos-rebuild.tests.target-host`

### Build log

[vm-test-run-nixos-rebuild-target-host.log](https://github.com/user-attachments/files/17349161/vm-test-run-nixos-rebuild-target-host.log), built with nixpkgs at d4c28e77c38d73b23346656c102a94d90af3cf60


### Additional context

Git bisection showed that this build/test failure is since 4cfbbb3c1ded303eccb09d53319dfb1cd862bfdc

### Notify maintainers

@K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
wroclaw in wroclaw-main in ~ 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.8, NixOS, 24.05 (Uakari), 24.05.git.1bfbbbe5bbf8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/nyllbam44cnws77pcrrrxzrb3ki6bjln-nixpkgs-self`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348043
