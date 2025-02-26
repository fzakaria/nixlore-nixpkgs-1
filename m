From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 26 Feb 2025 21:02:36 +0000
Message-ID: <367695.c2686189920@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2686189920
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently ollama fails to build on this branch:

```
error: builder for '/nix/store/jv4jljak71b6qh87xcg0hwvvkplb2b55-ollama-0.5.12.drv' failed with exit code 1;
       last 8 log lines:
       > Sourcing auto-add-driver-runpath-hook
       > Using autoAddDriverRunpath
       > Sourcing fix-elf-files.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sz5msr5n252rys43gj4a7bfyg9d5gmyd-source
       > source root is source
       > Running phase: patchPhase
       > substitute(): ERROR: file 'make/Makefile.rocm' does not exist
       For full logs, run 'nix log /nix/store/jv4jljak71b6qh87xcg0hwvvkplb2b55-ollama-0.5.12.drv'.
```
