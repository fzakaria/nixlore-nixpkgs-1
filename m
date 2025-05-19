From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Mon, 19 May 2025 12:08:21 +0000
Message-ID: <408590.rc2095563749@nixpkgs.nixlore.dev>
In-Reply-To: <408590.patch.f641798a1a79@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.patch.f641798a1a79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2095563749
X-GitHub-Login: pilz0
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

I think it would be better to use the packages directly from their github: https://github.com/matham/ffpyplayer/releases/tag/v4.5.2
