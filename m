From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scion: use buildGo121Module
Date: Mon, 01 Apr 2024 08:14:31 +0000
Message-ID: <298593.rc1546081348@nixpkgs.nixlore.dev>
In-Reply-To: <298593.patch.100f2cc57bde@nixpkgs.nixlore.dev>
References: <298593@nixpkgs.nixlore.dev> <298593.patch.100f2cc57bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298593#discussion_r1546081348
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scion/package.nix b/pkgs/by-name/sc/scion/package.nix
> @@ -1,5 +1,5 @@
>  { lib
> -, buildGoModule
> +, buildGo121Module

this should be done in all-packages.nix

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults
