From: "commitmaniac" <commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 2.4.3 -> 2.5.1
Date: Fri, 20 Feb 2026 05:18:27 +0000
Message-ID: <424958.rc2831428510@nixpkgs.nixlore.dev>
In-Reply-To: <424958.rc2831388309@nixpkgs.nixlore.dev>
References: <424958@nixpkgs.nixlore.dev> <424958.rc2831388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424958#discussion_r2831428510
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpkgconf/package.nix b/pkgs/by-name/li/libpkgconf/package.nix
> @@ -23,7 +26,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeBuildInputs = [
> +    automake
> +    autoconf
> +    libtool
> +    removeReferencesTo
> +  ];
> +
> +  preConfigure = "./autogen.sh";

I'm not sure what you're referring to. Can you provide a code suggestion or further context?
