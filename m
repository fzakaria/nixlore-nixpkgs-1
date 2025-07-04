From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Fri, 04 Jul 2025 23:07:09 +0000
Message-ID: <397611.rc2186182484@nixpkgs.nixlore.dev>
In-Reply-To: <397611.rc2181301991@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.rc2181301991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2186182484
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -105,28 +110,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (python3.withPackages (
> +        p: with p; [
> +          pip
> +          setuptools
> +          # wheel
> +        ]
> +      ))
> +    ];

You mean the entire `python3.withPackage ...` or just `wheel`?
