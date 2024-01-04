From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] rogauracore: init at 1.6.0
Date: Thu, 04 Jan 2024 14:25:43 +0000
Message-ID: <278570.rc1441822026@nixpkgs.nixlore.dev>
In-Reply-To: <278570.patch.c5bcddf67771@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev> <278570.patch.c5bcddf67771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570#discussion_r1441822026
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38220,10 +38220,6 @@ with pkgs;
>  
>    rili = callPackage ../games/rili { };
>  
> -  rogue = callPackage ../games/rogue {

Why are you removing rogue?
