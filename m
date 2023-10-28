From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amdgpu-arch: Failed to 'dlopen' libhsa-runtime64.so
Date: Sat, 28 Oct 2023 12:00:03 +0000
Message-ID: <263952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263952
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
❯ amdgpu-arch
Failed to 'dlopen' libhsa-runtime64.so
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix shell nixos\#rocmPackages.llvm.clang-unwrapped or nix shell nixos#llvmPackages_16.clang-unwrapped
2. amdgpu-arch

### Additional context
Also, why is amdgpu-arch only avaliable in clang-unwrapped and not in clang?

### Notify maintainers

 @acowley @lovesegfault @Madouura @Flakebi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.8, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263952
