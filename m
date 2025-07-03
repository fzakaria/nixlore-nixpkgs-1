From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Thu, 03 Jul 2025 01:30:06 +0000
Message-ID: <421460.rc2181311907@nixpkgs.nixlore.dev>
In-Reply-To: <421460.rc2179751342@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.rc2179751342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2181311907
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -55,12 +52,9 @@ rustPlatform.buildRustPackage rec {
>        rm -r wezterm-ssh/tests
>      '';
>  
> -  # dep: syntax causes build failures in rare cases
> -  # https://github.com/rust-secure-code/cargo-auditable/issues/124
> -  # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
>    auditable = false;

Mistake while rebasing 🤦🏻‍♂️
