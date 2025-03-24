From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Mon, 24 Mar 2025 16:39:18 +0000
Message-ID: <367695.rc2010552349@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc2006566171@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc2006566171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2010552349
X-GitHub-Login: LunNova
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

I believe it should work, will need to address this in a followup.
