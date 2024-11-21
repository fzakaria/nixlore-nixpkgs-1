From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Thu, 21 Nov 2024 04:00:11 +0000
Message-ID: <357162.rc1851281575@nixpkgs.nixlore.dev>
In-Reply-To: <357162.r2450169335@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev> <357162.r2450169335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#discussion_r1851281575
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -132,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-DBUILD_JAVA_BINDINGS=OFF"
>    ];
>  
> +

Seems to be an extraneous space change
```suggestion
```
