From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Wed, 16 Apr 2025 12:43:33 +0000
Message-ID: <398600.rc2046845368@nixpkgs.nixlore.dev>
In-Reply-To: <398600.rc2046812404@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.rc2046812404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2046845368
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -3,32 +3,27 @@
> [...]
> -  wrapQtAppsHook,
>    zlib,
>  
> -  LocalAuthentication,
> +  darwin,
>  
>    withKeePassBrowser ? true,
>    withKeePassBrowserPasskeys ? true,

Oh, I get it now. Done.
