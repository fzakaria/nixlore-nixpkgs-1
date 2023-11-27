From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package cuSPARSELt
Date: Mon, 27 Nov 2023 16:56:17 +0000
Message-ID: <270446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270446
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Introduce `cudaPackages.cusparselt` based on https://developer.download.nvidia.com/compute/cusparselt/redist/redistrib_0.5.0.json

This is required e.g. to remove the dependency on the runfile-based `cudatoolkit` in `python3Packages.cupy`

CC @NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270446
