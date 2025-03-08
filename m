From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:52:28 +0000
Message-ID: <388091.rc1986072149@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.6309837fd2c2@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.6309837fd2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986072149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308125228.3xTZY0CCz-oLPuhhyC70aiaDBtm4dX69o27xH2hFGnY@z>

> diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +        mit
> +        isc
> +        publicDomain
> +        cc0
> +      ]
> +      ++ lib.optional withCertGenerators [
> +        gpl2Only
> +        unfree

That is just a hack to make it more obvious when linking the gpl2Only code but also annoying.
