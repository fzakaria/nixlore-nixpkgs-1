From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Sun, 19 Nov 2023 09:17:08 +0000
Message-ID: <268378.rc1398361532@nixpkgs.nixlore.dev>
In-Reply-To: <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.patch.82d76ad78c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1398361532
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -540,6 +540,8 @@ with pkgs;
>  
>    comedilib = callPackage ../development/libraries/comedilib {  };
>  
> +  comfyui = callPackage ../applications/misc/comfyui { };

You can try the new method: put the package in `pkgs/by-name/co/comfyui/package.nix`.
In this way you don't need to add it manually to all-packages.nix.
