From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra-html5: init at v17
Date: Sun, 16 Mar 2025 13:14:01 +0000
Message-ID: <384529.rc1997604558@nixpkgs.nixlore.dev>
In-Reply-To: <384529.rc1997577747@nixpkgs.nixlore.dev>
References: <384529@nixpkgs.nixlore.dev> <384529.rc1997577747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384529#discussion_r1997604558
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  python3,
> +  uglify-js,
> +}:
> +stdenv.mkDerivation rec {

It doesn't really matter
