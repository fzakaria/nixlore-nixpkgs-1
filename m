From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hipcc straight up broken
Date: Thu, 02 Nov 2023 21:47:55 +0000
Message-ID: <265095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265095
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
hipcc not even shows --help

### Steps To Reproduce
Steps to reproduce the behavior:
1. bring `rocmPackages.hipcc` to a shell
2. `hipcc --help`
3. `Can't exec "/usr/local/cuda/bin/nvcc": No such file or directory at /nix/store/xs85f29kps1d5p69fhrcgl47a466zscs-hipcc-5.7.0/bin//hipcc.pl line 634.
failed to execute: No such file or directory`

### Expected behavior
Help message

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@NixOS/rocm-maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.2`
 - nixpkgs: `/nix/store/ki98w9ah1k5p62mfv5pjbb58szndc2g5-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265095
