From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: use rustPlatform.bindgenHook
Date: Sat, 30 Nov 2024 13:55:58 +0000
Message-ID: <360427.rc1864261974@nixpkgs.nixlore.dev>
In-Reply-To: <360427.patch.f826c0aafaea@nixpkgs.nixlore.dev>
References: <360427@nixpkgs.nixlore.dev> <360427.patch.f826c0aafaea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360427#discussion_r1864261974
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2345,9 +2345,7 @@ with pkgs;
>  
>    fdroidcl = pkgs.callPackage ../development/mobile/fdroidcl { };
>  
> -  fedimint = callPackage ../by-name/fe/fedimint/package.nix {
> -    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
> -  };
> +  fedimint = callPackage ../by-name/fe/fedimint/package.nix { };

We can delete this line! 😀
