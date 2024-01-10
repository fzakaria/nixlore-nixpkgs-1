From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mos: init at 3.4.1
Date: Wed, 10 Jan 2024 21:29:55 +0000
Message-ID: <278645.rc1447993529@nixpkgs.nixlore.dev>
In-Reply-To: <278645.patch.3bcb0ed710d3@nixpkgs.nixlore.dev>
References: <278645@nixpkgs.nixlore.dev> <278645.patch.3bcb0ed710d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278645#discussion_r1447993529
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mos/package.nix b/pkgs/by-name/mo/mos/package.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, undmg
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "Mos";

I'm not entirely sure if there is a rule, but I think the package should be lower case. There are other packages like [caprine](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/caprine-bin/default.nix) which are capitalized but still use lower case in nixpkgs. Also the commit message should then be changed to lower case.
