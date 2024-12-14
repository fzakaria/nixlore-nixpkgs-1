From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:42:19 +0000
Message-ID: <364975.rc1885068430@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885068430
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +stdenv.mkDerivation {
> +  pname = "ansi";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {
> +    owner = "NewDawn0";
> +    repo = "ansi";
> +    rev = "6b6d3b991706247af90f3f72c67238144f77a928";

Why not use a named tag?
