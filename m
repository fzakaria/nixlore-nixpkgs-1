From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfieldr: init at 1.1.0
Date: Thu, 15 May 2025 09:33:50 +0000
Message-ID: <407214.rc2090728405@nixpkgs.nixlore.dev>
In-Reply-To: <407214.rc2090452202@nixpkgs.nixlore.dev>
References: <407214@nixpkgs.nixlore.dev> <407214.rc2090452202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407214#discussion_r2090728405
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfieldr/package.nix b/pkgs/by-name/ou/outfieldr/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  stdenv,
> +  zig_0_14,
> +}:
> +
> +let
> +  zig = zig_0_14;
> +in
> +stdenv.mkDerivation rec {

Fixed :)
