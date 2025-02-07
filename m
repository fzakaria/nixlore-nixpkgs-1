From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Proftpd: init
Date: Fri, 07 Feb 2025 22:57:11 +0000
Message-ID: <379111.rc1947295508@nixpkgs.nixlore.dev>
In-Reply-To: <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
References: <379111@nixpkgs.nixlore.dev> <379111.patch.8a7be1eebc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379111#discussion_r1947295508
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  libcap,
> +  libsodium,
> +  openssl,
> +  zlib,
> +  libxcrypt-legacy,
> +}:
> +
> +stdenv.mkDerivation (orig: {

I think finalAttrs is more appropriate
