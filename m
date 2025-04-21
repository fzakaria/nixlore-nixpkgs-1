From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 08:11:17 +0000
Message-ID: <400157.rc2052112837@nixpkgs.nixlore.dev>
In-Reply-To: <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.patch.562172f0bad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052112837
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna/package.nix b/pkgs/by-name/dl/dleyna/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  buildInputs = [
> +    gupnp_1_6
> +    gupnp-av
> +    gupnp-dlna
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = toString (

This does not appear to be necessary any more (tested by replacing `stdenv` with `clangStdenv`).
