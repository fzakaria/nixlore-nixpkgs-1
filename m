From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcc: 0.129.0 -> 0.130.0
Date: Fri, 20 Sep 2024 08:59:24 +0000
Message-ID: <335580.rc1768248722@nixpkgs.nixlore.dev>
In-Reply-To: <335580.patch.8e14c8255e63@nixpkgs.nixlore.dev>
References: <335580@nixpkgs.nixlore.dev> <335580.patch.8e14c8255e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335580#discussion_r1768248722
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-automation/evcc/default.nix b/pkgs/servers/home-automation/evcc/default.nix
> @@ -1,11 +1,11 @@
>  { lib
>  , stdenv
> -, buildGoModule
> +, buildGo123Module

@mweinelt thoughts on  https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults ?
