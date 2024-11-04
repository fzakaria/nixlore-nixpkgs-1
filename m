From: "Hasnep" <Hasnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sqruff:_0.17.0_=E2=86=92_0.20.2?=
Date: Mon, 04 Nov 2024 13:43:58 +0000
Message-ID: <353394.rc1827755807@nixpkgs.nixlore.dev>
In-Reply-To: <353394.patch.de88955be618@nixpkgs.nixlore.dev>
References: <353394@nixpkgs.nixlore.dev> <353394.patch.de88955be618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353394#discussion_r1827755807
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
> @@ -11,21 +10,16 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-kIBjPh+rL4vzIAqGNYMpw39A0vADbHxi/PkhoG+QL6c=";
> -
> -  # Requires nightly features (feature(let_chains) and feature(trait_upcasting))
> -  RUSTC_BOOTSTRAP = true;
> -
> -  nativeBuildInputs = [ installShellFiles ];

Thanks for cleaning up this code :+1:
