From: "kmittman" <kmittman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: cudaPackages.cudnn releases.nix
Date: Sat, 16 Mar 2024 04:39:03 +0000
Message-ID: <296340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296340
X-GitHub-Login: kmittman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: `cudnn`
- JSON manifests: https://developer.download.nvidia.com/compute/cudnn/redist/
- Backported [manifest v3](https://github.com/NVIDIA/build-system-archive-import-examples/issues/6) format changes for: 
    - `8.5.0`
    - `8.6.0`
    - `8.7.0`
    - `8.8.0`
    - `8.8.1`
    - `8.9.0`
    - `8.9.1`
    - `8.9.3`
    - `8.9.4`
    - `8.9.5`
    - `8.9.6`
    - `8.9.7`

This fixes the missing CUDA variants

- Note 1: previously deliverables for `8.9.3` release were missing, that has been resolved
- Note 2: there were two `8.9.5` releases (`8.9.5.29` and `8.9.5.30` the new JSON is for the latter)

**Notify maintainers**

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296340
