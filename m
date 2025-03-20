From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 20 Mar 2025 23:37:17 +0000
Message-ID: <367695.rc2006608550@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc2006566171@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc2006566171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2006608550
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocprofiler/default.nix b/pkgs/development/rocm-modules/6/rocprofiler/default.nix
> @@ -32,12 +30,10 @@ let
> [...]
>        rocm-core
> -      rocm-thunk
> +      rocm-runtime
>        rocm-device-libs
>        roctracer
>        rocdbgapi
> -      rocm-smi
> -      hsa-amd-aqlprofile-bin

Do you know if it's supposed to work with the patch? If not, maybe adding an unfree version as another package is a good idea(and/or making it an option).
