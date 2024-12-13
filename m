From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 16:36:08 +0000
Message-ID: <364692.rc1884193875@nixpkgs.nixlore.dev>
In-Reply-To: <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.patch.25b756da95ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884193875
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  libadwaita,
> +  xorg,
> +}:
> +let
> +  fqpn = "com.github.joseexposito.touche";
> +in
> +stdenv.mkDerivation (finalAttrs: {

I don't know much about packaging JS-based projects, but is there any reason to use `mkDerivation` instead of something language-specific like `buildNpmPackage`?
