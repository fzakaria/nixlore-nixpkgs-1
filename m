From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uemacs: init at 4.0-unstable-2018-07-19
Date: Wed, 17 Jan 2024 11:54:38 +0000
Message-ID: <280151.rc1455366663@nixpkgs.nixlore.dev>
In-Reply-To: <280151.patch.18eb3e36ff59@nixpkgs.nixlore.dev>
References: <280151@nixpkgs.nixlore.dev> <280151.patch.18eb3e36ff59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280151#discussion_r1455366663
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +, stdenv
> +, fetchgit
> +, ncurses
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "uemacs";
> +  version = "4.0-2018-07-19";

this should be 4.0-unstable-2018-07-19, ill push that hopefully final fix later
