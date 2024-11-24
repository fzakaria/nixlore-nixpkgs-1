From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sun, 24 Nov 2024 23:26:19 +0000
Message-ID: <357774.rc1855576889@nixpkgs.nixlore.dev>
In-Reply-To: <357774.rc1855572739@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.rc1855572739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855576889
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7194,17 +7194,29 @@ with self; {
> [...]
> +      TestDeep
> +      TestDistManifest
> +      TestPod
> +      pkgs.libmysqlconnectorcpp
> +      pkgs.libxcrypt
> +      pkgs.openssl
> +      pkgs.zstd
> +    ];

I think it is  needed for `mytop.sh` and https://github.com/MariaDB/server/blob/eff9c198e32a828f610b93fad3a0f0eb63b3ded2/scripts/mytop.sh#L250-L255  seems to show that it is fine with `MariaDB` connector
