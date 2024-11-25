From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Mon, 25 Nov 2024 00:05:00 +0000
Message-ID: <357774.rc1855634851@nixpkgs.nixlore.dev>
In-Reply-To: <357774.rc1855572739@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.rc1855572739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855634851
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

it builds. I switched it over a a few days ago when building but thought that `mytop.sh` only supported the `mysql` version so didn't move forward -- looking over it again I misread the `mytop.sh` code, but like @FliegendeWurst implies, testing that it works is the hard part.
