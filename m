From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtabmap: 0.21.13 -> 0.22.1
Date: Mon, 14 Jul 2025 08:33:41 +0000
Message-ID: <424940.rc2204214769@nixpkgs.nixlore.dev>
In-Reply-To: <424940.rc2203950961@nixpkgs.nixlore.dev>
References: <424940@nixpkgs.nixlore.dev> <424940.rc2203950961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424940#discussion_r2204214769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
> @@ -38,22 +38,22 @@
> [...]
> -  ];
> +  # patches = [
> +  #   (fetchpatch {
> +  #     # Fix the ctor and dtor warning
> +  #     url = "https://github.com/introlab/rtabmap/pull/1496/commits/84c59a452b40a26edf1ba7ec8798700a2f9c3959.patch";
> +  #     hash = "sha256-kto02qcL2dW8Frt81GA+OCldPgCF5bAs/28w9amcf0o=";
> +  #   })
> +  # ];

Indeed, done.
