From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: fix most functionalities missing and dangling symlink
Date: Wed, 19 Feb 2025 22:50:24 +0000
Message-ID: <382261.rc1962479074@nixpkgs.nixlore.dev>
In-Reply-To: <382261.rc1960980321@nixpkgs.nixlore.dev>
References: <382261@nixpkgs.nixlore.dev> <382261.rc1960980321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382261#discussion_r1962479074
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -30,23 +28,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      yarnConfigHook
>      yarnBuildHook
> -    yarnInstallHook
>      nodejs
> +    patchelf

Also FWIW, build seems to run fine on x86_64-darwin without patchelf: https://github.com/NixOS/nixpkgs/pull/382261/checks?check_run_id=37496412216

Not sure what issue you encountered locally :thinking:
