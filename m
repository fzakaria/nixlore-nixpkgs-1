From: "timothyklim" <timothyklim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Fri, 15 Dec 2023 01:38:25 +0000
Message-ID: <273876.rc1427463892@nixpkgs.nixlore.dev>
In-Reply-To: <273876.rc1427078571@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev> <273876.rc1427078571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#discussion_r1427463892
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -53,7 +53,7 @@
>  , firmware ? openSha256 != null || useFabricmanager
>    # Whether the user accepts the NVIDIA Software License
>  , config
> -, acceptLicense ? config.nvidia.acceptLicense or false
> +, acceptLicense ? config.nvidia.acceptLicense or true

I forget to delete it after tests in repl.
