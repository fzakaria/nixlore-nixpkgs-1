From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apptainer: can't run in the sandbox
Date: Thu, 15 Aug 2024 12:49:27 +0000
Message-ID: <334853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334853
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
❯ nom build github:NixOS/nixpkgs/master#apptainer.gpuChecks.saxpy --impure # github:NixOS/nixpkgs/bc4272b10c3715186c05c5fc2f33f575d123ec8a
...
run-apptainer-cuda-saxpy> WARNING: Could not find any nv files on this host!
run-apptainer-cuda-saxpy> INFO:    gocryptfs not found, will not be able to use gocryptfs
run-apptainer-cuda-saxpy> INFO:    Cleanup error: while unmounting /nix/store/9yqzgp1k7a2wlkxdmif6zlihdfhy4dp7-apptainer-1.3.3/var/lib/apptainer/mnt/session/fy
run-apptainer-cuda-saxpy> FATAL:   container creation failed: open /etc/resolv.conf: no such file or directory
error: builder for '/nix/store/ghznd30lyifr19k1fm8hk7pcvl9j9b1c-run-apptainer-cuda-saxpy.drv' failed with exit code 255;
```

Part of https://github.com/NixOS/nixpkgs/issues/177908

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334853
