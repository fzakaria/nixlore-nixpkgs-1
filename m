From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoekt: unstable-2022-11-09 -> 0-unstable-2024-09-05
Date: Tue, 10 Sep 2024 20:17:28 +0000
Message-ID: <340626.rc1752670524@nixpkgs.nixlore.dev>
In-Reply-To: <340626.rc1751015915@nixpkgs.nixlore.dev>
References: <340626@nixpkgs.nixlore.dev> <340626.rc1751015915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340626#discussion_r1752670524
X-GitHub-Login: thoughtpolice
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

Done. Also rebased on latest trunk.
