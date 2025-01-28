From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions: use fetchCargoVendor
Date: Tue, 28 Jan 2025 17:48:31 +0000
Message-ID: <377518.rc1932618088@nixpkgs.nixlore.dev>
In-Reply-To: <377518.patch.ccb11cb38af2@nixpkgs.nixlore.dev>
References: <377518@nixpkgs.nixlore.dev> <377518.patch.ccb11cb38af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377518#discussion_r1932618088
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/doc/default.nix b/pkgs/tools/package-management/lix/doc/default.nix
> @@ -2,17 +2,16 @@
> [...]
> -  cargoLock ? null,
> +  cargoDeps,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "lix-doc";
>    sourceRoot = "${src.name or src}/lix-doc";
> +  useFetchCargoVendor = true;

Is this needed?
