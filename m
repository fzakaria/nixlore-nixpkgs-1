From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vzic: init at 0-unstable-2024-06-04
Date: Sat, 04 May 2024 00:05:31 +0000
Message-ID: <299093.rc1589818648@nixpkgs.nixlore.dev>
In-Reply-To: <299093.rc1587398855@nixpkgs.nixlore.dev>
References: <299093@nixpkgs.nixlore.dev> <299093.rc1587398855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299093#discussion_r1589818648
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vz/vzic/package.nix b/pkgs/by-name/vz/vzic/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    glib
> +    libical
> +  ];
> +  OLSON_DIR = version;
> +  PRODUCT_ID = "-//NixOS//NONSGML Citadel calendar//EN";
> +  TZID_PREFIX = "/NixOS/Olson_%D_1/";
> +
> +  installPhase = ''

There's no install rule in Makefile, so it should be done manually
