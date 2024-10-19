From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 19 Oct 2024 18:24:36 +0000
Message-ID: <349360.rc1807443347@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1807435807@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1807435807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1807443347
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -0,0 +1,92 @@
> [...]
> +        runHook postBuild
> +      '';
> +
> +      dontInstall = true;
> +      dontFixup = true;
> +
> +      outputHash = hash;
> +      outputHashAlgo = "sha256";

Fixed
