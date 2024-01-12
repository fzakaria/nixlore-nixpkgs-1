From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Fri, 12 Jan 2024 11:51:29 +0000
Message-ID: <280482.c1888966614@nixpkgs.nixlore.dev>
In-Reply-To: <280482@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#issuecomment-1888966614
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `OCL_ICD_VENDORS=$(nix-build '<nixpkgs>' --no-out-link -A rocm-opencl-icd)/etc/OpenCL/vendors/ nix-shell -I nixpkgs=. -p 'callPackage pkgs/tools/security/john {}' --run "john --list=opencl-devices"` which shows my AMD GPU.
