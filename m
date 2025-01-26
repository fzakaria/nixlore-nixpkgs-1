From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake-edit: 0.1.0 -> 0.0.2
Date: Sun, 26 Jan 2025 18:22:03 +0000
Message-ID: <376948.rc1929837681@nixpkgs.nixlore.dev>
In-Reply-To: <376948.rc1929795046@nixpkgs.nixlore.dev>
References: <376948@nixpkgs.nixlore.dev> <376948.rc1929795046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376948#discussion_r1929837681
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flake-edit/package.nix b/pkgs/by-name/fl/flake-edit/package.nix
> @@ -46,6 +45,8 @@ rustPlatform.buildRustPackage rec {
>      installShellCompletion --zsh --name _flake-edit target/assets/_flake-edit
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

The previously released version is `0.0.1`, but it was packaged as `0.1.0`, the script would do everything correctly.
But good thinking!
