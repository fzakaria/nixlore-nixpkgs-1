From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] default-gcc-version: 12 -> 13 if !isDarwin && !isAarch64
Date: Mon, 04 Dec 2023 00:04:38 +0000
Message-ID: <268097.rc1413245944@nixpkgs.nixlore.dev>
In-Reply-To: <268097.patch.195e99083c12@nixpkgs.nixlore.dev>
References: <268097@nixpkgs.nixlore.dev> <268097.patch.195e99083c12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268097#discussion_r1413245944
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7756,7 +7756,8 @@ with pkgs;
>    rar2fs = callPackage ../tools/filesystems/rar2fs { };
>  
>    rocmPackages = rocmPackages_5;
> -  rocmPackages_5 = recurseIntoAttrs (callPackage ../development/rocm-modules/5 { });
> +  rocmPackages_5 = recurseIntoAttrs (callPackage ../development/rocm-modules/5 {
> +  });

What is the point of this?
