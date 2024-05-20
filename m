From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Mon, 20 May 2024 10:28:35 +0000
Message-ID: <310701.rc1606570373@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1605124568@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1605124568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1606570373
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "zotify-dev";
> +    repo = "zotify";
> +    # repository has no version tags
> +    rev = "5da27d32a1f522e80a3129c61f939b1934a0824a";
> +    hash = "sha256-KA+Q4sk+riaFTybRQ3aO5lgPg4ECZE6G+By+x2uP/VM=";
> +  };
> +
> +  build-system = [ python3Packages.setuptools ];

Unless `python3.pkgs` has been recently made to work with splicing, it isn't. The manual was specifically updated to advertise `python3Packages` instead of `python3.pkgs`: https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function
