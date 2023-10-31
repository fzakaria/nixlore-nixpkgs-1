From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Tue, 31 Oct 2023 16:15:15 +0000
Message-ID: <264522.c1787543507@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1787543507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having taken a scan of the upstream CMake definition: https://github.com/intel/compute-runtime/blob/master/CMakeLists.txt - the up-to-date Nix package here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/intel-compute-runtime/default.nix#L27 is missing the NEO_BUILD_WITH_OCL and BUILD_WITH_L0. You can download this Nix file, edit it to include these options at the linked line and build it on your machine with:

I think BUILD_WITH_L0 gets turned on automatically? if NEO_BITS is 64, and same with NEO_BUILD_WITH_OCL as my clinfo output says " Device Version                                  OpenCL 3.0 NEO "
