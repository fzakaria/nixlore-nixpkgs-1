From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-02-23 -> 0-unstable-2025-05-18
Date: Mon, 26 May 2025 14:49:41 +0000
Message-ID: <410310.rc2107498286@nixpkgs.nixlore.dev>
In-Reply-To: <410310.patch.5e7fa3c3d014@nixpkgs.nixlore.dev>
References: <410310@nixpkgs.nixlore.dev> <410310.patch.5e7fa3c3d014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410310#discussion_r2107498286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -55,7 +55,10 @@ rustPlatform.buildRustPackage rec {
>        rm -r wezterm-ssh/tests
>      '';
>  
> -  cargoHash = "sha256-WyQYmRNlabJaCTJm7Cn9nkXfOGAcOHwhoD9vmEggrDw=";
> +  # https://github.com/wezterm/wezterm/pull/6960/commits/cb409f1213be314bb16e59b7147da8da16d12769#diff-c6652db0a7201b6411f7af58e81a051211a22b544efededd8e514ce8bf1c4646R134

```suggestion
  # dep: syntax causes build failures in rare cases
  # https://github.com/rust-secure-code/cargo-auditable/issues/124
  # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
```
