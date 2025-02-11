From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-websocket: init at 0.2.0
Date: Tue, 11 Feb 2025 17:59:38 +0000
Message-ID: <381168.rc1951332271@nixpkgs.nixlore.dev>
In-Reply-To: <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
References: <381168@nixpkgs.nixlore.dev> <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381168#discussion_r1951332271
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  fetchurl,
> +  guile,
> +  guile-gnutls,
> +  texinfo,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation rec {

please use finalAttrs pattern here instead
