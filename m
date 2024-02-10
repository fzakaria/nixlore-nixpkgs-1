From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 17.2.1 -> 18.0.0
Date: Sat, 10 Feb 2024 15:28:45 +0000
Message-ID: <287492.rc1485169684@nixpkgs.nixlore.dev>
In-Reply-To: <287492.patch.3b5e4b9d76ea@nixpkgs.nixlore.dev>
References: <287492@nixpkgs.nixlore.dev> <287492.patch.3b5e4b9d76ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287492#discussion_r1485169684
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -290,9 +290,9 @@ with pkgs;
> [...]
>    _0x =  callPackage ../tools/misc/0x { };
>  
> -  atuin = callPackage ../tools/misc/atuin {
> -    inherit (darwin.apple_sdk.frameworks) AppKit Security SystemConfiguration;
> -  };
> +  #atuin = callPackage ../tools/misc/atuin {
> +  #  inherit (darwin.apple_sdk.frameworks) AppKit Security SystemConfiguration;
> +  #};

Why not just remove these lines? We can always recover them from the git history if needed.
