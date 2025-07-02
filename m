From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Wed, 02 Jul 2025 10:54:21 +0000
Message-ID: <421460.rc2179751342@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2179751342
X-GitHub-Login: SuperSandro2000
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

Why would we want to remove those comments?
