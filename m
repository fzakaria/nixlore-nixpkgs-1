From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [python3Packages.]uv: Remove dependencies on `cmake` and `pkg-config`
Date: Fri, 16 May 2025 23:06:40 +0000
Message-ID: <407665.rc2093759757@nixpkgs.nixlore.dev>
In-Reply-To: <407665.patch.6766f806cfb1@nixpkgs.nixlore.dev>
References: <407665@nixpkgs.nixlore.dev> <407665.patch.6766f806cfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407665#discussion_r2093759757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -64,9 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      ''
>    );
>  
> -  nativeInstallCheckInputs = [
> -    versionCheckHook
> -  ];
> +  nativeInstallCheckInputs = [ versionCheckHook ];

Why does this change?
