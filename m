From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mev-boost: init at 1.6
Date: Fri, 10 Nov 2023 20:36:58 +0000
Message-ID: <266712.rc1389890404@nixpkgs.nixlore.dev>
In-Reply-To: <266712.r1725585995@nixpkgs.nixlore.dev>
References: <266712@nixpkgs.nixlore.dev> <266712.r1725585995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266712#discussion_r1389890404
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37132,6 +37132,8 @@ with pkgs;
>  
>    masari = callPackage ../applications/blockchains/masari { };
>  
> +  mev-boost = callPackage ../applications/blockchains/mev-boost { };

If possible, this should be removed and the package should then be moved to the `pkgs/by-name/so/some-example/package.nix` hierarchy, as it is the preferred way of adding new packages.
