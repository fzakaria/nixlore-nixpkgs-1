From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 19:58:02 +0000
Message-ID: <380691.rc2258149361@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc2258060869@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc2258060869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2258149361
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix b/pkgs/development/python-modules/nixpkgs-updaters-library/default.nix
> @@ -29,16 +29,16 @@
>  }:
>  buildPythonPackage rec {
>    pname = "nixpkgs-updaters-library";
> -  version = "1.2.0";
> +  version = "3.0.0";

Created #431561
