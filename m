From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix versionCheckHook by specifing executable
Date: Sun, 22 Dec 2024 19:37:33 +0000
Message-ID: <367435.rc1895035122@nixpkgs.nixlore.dev>
In-Reply-To: <367435.rc1895034454@nixpkgs.nixlore.dev>
References: <367435@nixpkgs.nixlore.dev> <367435.rc1895034454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367435#discussion_r1895035122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -251,6 +251,7 @@ stdenv.mkDerivation (
>      nativeInstallCheckInputs = [
>        versionCheckHook
>      ];
> +    versionCheckProgram = "${placeholder "out"}/bin/nvim";

I had put it originally but have surely made a mistake when pushing to my remote branch... Thanks for fixing it.
