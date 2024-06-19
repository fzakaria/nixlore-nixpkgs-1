From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-fcitx5: merge with fcitx5-catppuccin
Date: Wed, 19 Jun 2024 23:18:08 +0000
Message-ID: <321094.rc1646749678@nixpkgs.nixlore.dev>
In-Reply-To: <321094.patch.6f52adb1fe16@nixpkgs.nixlore.dev>
References: <321094@nixpkgs.nixlore.dev> <321094.patch.6f52adb1fe16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321094#discussion_r1646749678
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
> @@ -14,18 +15,23 @@ stdenvNoCC.mkDerivation {
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
>    meta = {
>      description = "Soothing pastel theme for Fcitx5";
>      homepage = "https://github.com/catppuccin/fcitx5";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ pluiedev ];
> +    maintainers = with lib.maintainers; [ pluiedev Guanran928 ];

nit: nixfmt here?
