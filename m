From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight-pointer: init at 1.1.3
Date: Tue, 21 May 2024 19:05:56 +0000
Message-ID: <312321.rc1608833122@nixpkgs.nixlore.dev>
In-Reply-To: <312321.patch.f5bef14d31ed@nixpkgs.nixlore.dev>
References: <312321@nixpkgs.nixlore.dev> <312321.patch.f5bef14d31ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312321#discussion_r1608833122
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +, stdenv
> +, fetchFromGitHub
> +, libX11
> +, xorg
> +, libXext
> +}:
> +
> +stdenv.mkDerivation rec {

Use `finalAttrs` instead of `rec`
