From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-sddm: init at 0-unstable-2023-12-05
Date: Sat, 20 Jan 2024 18:32:35 +0000
Message-ID: <279136.rc1460597873@nixpkgs.nixlore.dev>
In-Reply-To: <279136.patch.09186050a864@nixpkgs.nixlore.dev>
References: <279136@nixpkgs.nixlore.dev> <279136.patch.09186050a864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279136#discussion_r1460597873
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-sddm/package.nix b/pkgs/by-name/ca/catppuccin-sddm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +, fetchFromGitHub
> +, libsForQt5
> +, flavors ? [ "latte" "frappe" "macchiato" "mocha" ]
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "catppuccin-sddm";
> +  version = "unstable-2023-12-05";

Due to new guidelines, I believe this should be `0-unstable-2023-12-05`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
