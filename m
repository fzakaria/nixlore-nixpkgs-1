From: "leonm1" <leonm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 21:41:28 +0000
Message-ID: <264087.rc1452759092@nixpkgs.nixlore.dev>
In-Reply-To: <264087.rc1375510467@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.rc1375510467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1452759092
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
> @@ -26,9 +29,27 @@
> [...]
> +      rev = "refs/tags/v1.2.0.1";
> +      hash = "sha256-p3P0n5oKRasYz386K2bhN3QVfN6oFndFIUWLEUWB0ss=";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp $src/credentials/development/paa-root-certs/* $out/
> +    '';

Done.
