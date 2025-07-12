From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: 0.11.0 -> 0.12.2
Date: Sat, 12 Jul 2025 03:26:07 +0000
Message-ID: <424425.rc2202279731@nixpkgs.nixlore.dev>
In-Reply-To: <424425.rc2202271202@nixpkgs.nixlore.dev>
References: <424425@nixpkgs.nixlore.dev> <424425.rc2202271202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424425#discussion_r2202279731
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
> @@ -174,7 +174,7 @@ makeScopeWithSplicing' {
>  
>          kreport = callPackage ../development/libraries/kreport { };
>  
> -        kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
> +        kquickimageedit = callPackage ../development/libraries/kquickimageedit/0.3.0.nix { };

0.3.0 is really the last version that supports Qt 5, so `libsForQt5.kquickimageedit` can't be updated as is.
