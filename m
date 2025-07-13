From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-enhanced: init at 1.3.0
Date: Sun, 13 Jul 2025 00:44:08 +0000
Message-ID: <424686.rc2203036747@nixpkgs.nixlore.dev>
In-Reply-To: <424686.rc2203034646@nixpkgs.nixlore.dev>
References: <424686@nixpkgs.nixlore.dev> <424686.rc2203034646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424686#discussion_r2203036747
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  systemdLibs,
> +  alsa-lib,
> +  nwjs,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "deezer-enhanced";
> +  version = "1.2.0";

I had put it under this version because I had errors concerning libGL.so during my tests
