From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: drop
Date: Tue, 25 Mar 2025 15:57:42 +0000
Message-ID: <391122.rc2012432108@nixpkgs.nixlore.dev>
In-Reply-To: <391122.patch.65748e762197@nixpkgs.nixlore.dev>
References: <391122@nixpkgs.nixlore.dev> <391122.patch.65748e762197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391122#discussion_r2012432108
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -469,6 +469,7 @@ mapAliases {
>    fastnlo = throw "'fastnlo' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2024-10-17
>    fastnlo_toolkit = fastnlo-toolkit; # Added 2024-01-03
>    fcitx5-catppuccin = catppuccin-fcitx5; # Added 2024-06-19
> +  fdr = throw "fdr cannot be built from source and depends on Python 2.x"; # Added 2025-03-19

```suggestion
  fdr = throw "fdr has been removed, as it cannot be built from source and depends on Python 2.x"; # Added 2025-03-19
```
nit: maybe be explicit about the removal?
