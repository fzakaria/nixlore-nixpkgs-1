From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltris: 1.2.7 -> 1.2.8
Date: Sun, 25 Feb 2024 19:23:27 +0000
Message-ID: <291413.rc1501881207@nixpkgs.nixlore.dev>
In-Reply-To: <291413.patch.ad383118e36e@nixpkgs.nixlore.dev>
References: <291413@nixpkgs.nixlore.dev> <291413.patch.ad383118e36e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291413#discussion_r1501881207
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37132,7 +37132,7 @@ with pkgs;
>  
>    lpairs2 = callPackage ../games/lgames/lpairs2 { };
>  
> -  ltris = callPackage ../games/lgames/ltris { };
> +  ltris = lgames-ltris;

Shouldn't this be in the aliases ?
