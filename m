From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 17.2.1 -> 18.0.0
Date: Sat, 10 Feb 2024 15:33:43 +0000
Message-ID: <287492.rc1485171376@nixpkgs.nixlore.dev>
In-Reply-To: <287492.rc1485169684@nixpkgs.nixlore.dev>
References: <287492@nixpkgs.nixlore.dev> <287492.rc1485169684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287492#discussion_r1485171376
X-GitHub-Login: 0x4A6F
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

Yeah, that was an intermediate state.
