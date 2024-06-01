From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: add isl_0_23
Date: Sat, 01 Jun 2024 13:05:19 +0000
Message-ID: <316401.rc1623219723@nixpkgs.nixlore.dev>
In-Reply-To: <316401.rc1623217087@nixpkgs.nixlore.dev>
References: <316401@nixpkgs.nixlore.dev> <316401.rc1623217087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316401#discussion_r1623219723
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.23.0.nix b/pkgs/development/libraries/isl/0.23.0.nix
> @@ -0,0 +1,11 @@
> +import ./generic.nix rec {
> +  version = "0.23";
> +  urls = [
> +    "mirror://sourceforge/libisl/isl-${version}.tar.xz"
> +    "https://libisl.sourceforge.io/isl-${version}.tar.xz"
> +  ];
> +  sha256 = "";

Wow.... I must have forgotten to add the changes, fixed sorry :) 🤦
