From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nominatim-ui: rewrite packaging to add missing files and add custom config support
Date: Mon, 07 Jul 2025 12:54:56 +0000
Message-ID: <421464.rc2189995061@nixpkgs.nixlore.dev>
In-Reply-To: <421464.rc2185570627@nixpkgs.nixlore.dev>
References: <421464@nixpkgs.nixlore.dev> <421464.rc2185570627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421464#discussion_r2189995061
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nominatim-ui/package.nix b/pkgs/by-name/no/nominatim-ui/package.nix
> @@ -15,6 +37,43 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    nodejs
> +    yarn
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME=$(mktemp -d)

Done.
