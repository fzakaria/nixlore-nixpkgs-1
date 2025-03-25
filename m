From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mni_autoreg: unstable-2022-05-20 -> 0.99.70-unstable-2024-10-04, unbreak on GCC 14
Date: Tue, 25 Mar 2025 16:23:01 +0000
Message-ID: <392153.rc2012479346@nixpkgs.nixlore.dev>
In-Reply-To: <392153.patch.4bff863c27be@nixpkgs.nixlore.dev>
References: <392153@nixpkgs.nixlore.dev> <392153.patch.4bff863c27be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392153#discussion_r2012479346
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mni_autoreg/package.nix b/pkgs/by-name/mn/mni_autoreg/package.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation {
>      MNI-Perllib
>    ];
>  
> +  NIX_CFLAGS_COMPILE = toString [

nit: `env.NIX_CFLAGS_COMPILE` is preferred.
