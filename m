From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: fix `sixel` feature support
Date: Thu, 22 May 2025 17:57:26 +0000
Message-ID: <409823.rc2103118830@nixpkgs.nixlore.dev>
In-Reply-To: <409823.patch.021390a391ba@nixpkgs.nixlore.dev>
References: <409823@nixpkgs.nixlore.dev> <409823.patch.021390a391ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409823#discussion_r2103118830
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -22,19 +22,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
> +  doInstallCheck = true;
>    nativeInstallCheckInputs = [
>      versionCheckHook
>    ];
>    versionCheckProgramArg = "--version";
> -  doInstallCheck = true;

Was that intentional?
