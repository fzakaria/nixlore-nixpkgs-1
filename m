From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 29 Mar 2025 00:19:40 +0000
Message-ID: <367695.rc2019614602@nixpkgs.nixlore.dev>
In-Reply-To: <367695.rc2006566171@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.rc2006566171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r2019614602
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

As a note, I tried the entire day yesterday to get rocprofiler working, but wasn't able to.
After manually adding `hsa-amd-aqlprofiler` back in, it still failed, so I then added the patches you removed back(after modifying them for the new version slightly).
Still failed to fully run rocprofiler on anything. 
I believe i am now out of my depth and time in being able to get this to work unfortunately, so I thought I'd at least let you know that it might take a bit of work to get it working.

(But please do still do it if you can!)
