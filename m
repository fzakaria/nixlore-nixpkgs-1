From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaidan: 0.11.0 -> 0.12.2
Date: Sat, 12 Jul 2025 04:24:40 +0000
Message-ID: <424425.rc2202310167@nixpkgs.nixlore.dev>
In-Reply-To: <424425.rc2202271202@nixpkgs.nixlore.dev>
References: <424425@nixpkgs.nixlore.dev> <424425.rc2202271202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424425#discussion_r2202310167
X-GitHub-Login: Prince213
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

I see.

Note: libsForQt5.kquickimageedit is 0.3.0 and kdePackages.kquickimageedit is 0.5.1.
