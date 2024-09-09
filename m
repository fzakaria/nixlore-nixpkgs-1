From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoekt: unstable-2022-11-09 -> 0-unstable-2024-09-05
Date: Mon, 09 Sep 2024 22:33:34 +0000
Message-ID: <340626.rc1751015915@nixpkgs.nixlore.dev>
In-Reply-To: <340626.patch.2058db7fda72@nixpkgs.nixlore.dev>
References: <340626@nixpkgs.nixlore.dev> <340626.patch.2058db7fda72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340626#discussion_r1751015915
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7443,9 +7443,7 @@ with pkgs;
>  
>    zeekscript = callPackage ../tools/security/zeekscript { };
>  
> -  zoekt = callPackage ../tools/text/zoekt {
> -    buildGoModule = buildGo121Module;
> -  };
> +  zoekt = callPackage ../tools/text/zoekt { };

Migrate it to by name.
