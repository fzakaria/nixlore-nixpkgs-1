From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltris: 1.2.7 -> 1.2.8
Date: Sun, 25 Feb 2024 20:41:37 +0000
Message-ID: <291413.rc1501893601@nixpkgs.nixlore.dev>
In-Reply-To: <291413.rc1501881207@nixpkgs.nixlore.dev>
References: <291413@nixpkgs.nixlore.dev> <291413.rc1501881207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291413#discussion_r1501893601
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

The PR LGTM, but I'm totally unsure about this... maybe asking in Matrix? I don't really know what to do in here. I made a PR lately where I had to deal with aliases... see it by yourself, maybe it might give ideas? Here: https://github.com/NixOS/nixpkgs/pull/285828#issuecomment-1962887792
