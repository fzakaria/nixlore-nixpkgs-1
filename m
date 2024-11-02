From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trunk: fix build on darwin
Date: Sat, 02 Nov 2024 10:39:23 +0000
Message-ID: <353076.rc1826544044@nixpkgs.nixlore.dev>
In-Reply-To: <353076.patch.f9310ec1a92a@nixpkgs.nixlore.dev>
References: <353076@nixpkgs.nixlore.dev> <353076.patch.f9310ec1a92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353076#discussion_r1826544044
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12887,9 +12887,7 @@ with pkgs;
>  
>    trezor-suite = callPackage ../applications/blockchains/trezor-suite { };
>  
> -  trunk = callPackage ../development/tools/trunk {
> -    inherit (darwin.apple_sdk.frameworks) CoreServices SystemConfiguration;
> -  };
> +  trunk = callPackage ../development/tools/trunk { };

Nice time to migrate it to by-name
