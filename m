From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isa-l_crypto: init at 2.25.0
Date: Fri, 03 Jul 2026 17:13:10 +0000
Message-ID: <377499.rc3521163949@nixpkgs.nixlore.dev>
In-Reply-To: <377499.patch.5fc09a5b5c56@nixpkgs.nixlore.dev>
References: <377499@nixpkgs.nixlore.dev> <377499.patch.5fc09a5b5c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377499#discussion_r3521163949
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isa-l_crypto/package.nix b/pkgs/by-name/is/isa-l_crypto/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nasm,
> +  autoreconfHook,
> +
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "isa-l_crypto";
> +  version = "2.25.0";

Meanwhile 2.26.1 was released. @mtahernia are you still interested in the package?
