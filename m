From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isa-l_crypto: init at 2.25.0
Date: Fri, 03 Jul 2026 16:55:39 +0000
Message-ID: <377499.rc3521108903@nixpkgs.nixlore.dev>
In-Reply-To: <377499.rc1933930893@nixpkgs.nixlore.dev>
References: <377499@nixpkgs.nixlore.dev> <377499.rc1933930893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377499#discussion_r3521108903
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isa-l_crypto/package.nix b/pkgs/by-name/is/isa-l_crypto/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeBuildInputs = [
> +    nasm
> +    autoreconfHook
> +  ];
> +
> +  preConfigure = ''
> +    export AS=""
> +  '';

This is preConfigure, so doesn't make much sense
