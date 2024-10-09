From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.155.2 -> 0.156.0
Date: Wed, 09 Oct 2024 20:50:00 +0000
Message-ID: <347546.rc1794207845@nixpkgs.nixlore.dev>
In-Reply-To: <347546.rc1794181322@nixpkgs.nixlore.dev>
References: <347546@nixpkgs.nixlore.dev> <347546.rc1794181322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347546#discussion_r1794207845
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -243,15 +243,18 @@ rustPlatform.buildRustPackage rec {
>      runHook postInstall
>    '';
>  
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgram = "zeditor";

Indeed, it's all good now !
