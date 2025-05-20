From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Tue, 20 May 2025 05:40:18 +0000
Message-ID: <408590.rc2096966290@nixpkgs.nixlore.dev>
In-Reply-To: <408590.rc2095563749@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.rc2095563749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2096966290
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpyplayer/default.nix b/pkgs/development/python-modules/ffpyplayer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  stdenv
> +}:
> +buildPythonPackage {
> +  pname = "ffpyplayer";
> +  version = "v4.5.2";
> +  format = "wheel";
> +
> +  src = fetchurl {

makes sense, easier to bump versions in the future. updated + linted commits
