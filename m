From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Budgie Desktop 10.9
Date: Mon, 29 Jan 2024 01:58:57 +0000
Message-ID: <284633.rc1469004172@nixpkgs.nixlore.dev>
In-Reply-To: <284633.rc1468968528@nixpkgs.nixlore.dev>
References: <284633@nixpkgs.nixlore.dev> <284633.rc1468968528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284633#discussion_r1469004172
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, mkXfceDerivation }:
> +
> +mkXfceDerivation {
> +  category = "xfce";
> +  pname = "libxfce4windowing";
> +  version = "4.19.2";

> should I add them?

Yeah, that will be nice
