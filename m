From: "Darkflicker" <Darkflicker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GWE (GreenWithEnvy) does not run due to missing Python module
Date: Thu, 23 Nov 2023 19:37:30 +0000
Message-ID: <269482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269482
X-GitHub-Login: Darkflicker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
GWE does not run due to missing Python module `reactivex`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start GWE

### Expected behavior
GWE runs

### Screenshots
![Screenshot_20231124_000507](https://github.com/NixOS/nixpkgs/assets/26320874/2d4418be-a87f-4fe9-a8d8-5a9d3ae35f16)

### Notify maintainers
@IvarWithoutBones @ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269482
