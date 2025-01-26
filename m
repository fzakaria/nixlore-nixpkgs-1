From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Sun, 26 Jan 2025 13:19:11 +0000
Message-ID: <375838.c2614416400@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2614416400
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the patches doesn't apply for me. Am I missing something?

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Creating directory NVIDIA-Linux-x86_64-565.77
Verifying archive integrity... OK
Uncompressing NVIDIA Accelerated Graphics Driver for Linux-x86_64 565.77......................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
source root is NVIDIA-Linux-x86_64-565.77
setting SOURCE_DATE_EPOCH to timestamp 1732753537 of file "NVIDIA-Linux-x86_64-565.77/nvidia-bug-report.sh"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/58rj1ffpvdya7d6ynl4fk0jg9ia5qr1r-fix-for-linux-6.13.patch
patching file kernel/nvidia-modeset/nvidia-modeset.Kbuild
patching file kernel/nvidia/nvidia.Kbuild
applying patch /nix/store/5wkqsk7qbaiw1gqdlmgdw2ai3kqac78c-nvidia-nv-Convert-symbol-namespace-to-string-literal.patch
patching file kernel/nvidia/nv.c
Hunk #2 FAILED at 128.
1 out of 2 hunks FAILED -- saving rejects to file kernel/nvidia/nv.c.rej
```
