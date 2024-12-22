From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: fix versionCheckHook by specifing executable
Date: Sun, 22 Dec 2024 19:34:35 +0000
Message-ID: <367435.rc1895034454@nixpkgs.nixlore.dev>
In-Reply-To: <367435.patch.409dd4c58e56@nixpkgs.nixlore.dev>
References: <367435@nixpkgs.nixlore.dev> <367435.patch.409dd4c58e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367435#discussion_r1895034454
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -251,6 +251,7 @@ stdenv.mkDerivation (
>      nativeInstallCheckInputs = [
>        versionCheckHook
>      ];
> +    versionCheckProgram = "${placeholder "out"}/bin/nvim";

https://github.com/NixOS/nixpkgs/blob/5f023837c82570f0be4044ff2f073b7730236d82/doc/hooks/versionCheckHook.section.md?plain=1#L32
