From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 07:39:40 +0000
Message-ID: <386514.rc2071225343@nixpkgs.nixlore.dev>
In-Reply-To: <386514.rc2071213635@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.rc2071213635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071225343
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decibels/package.nix b/pkgs/by-name/de/decibels/package.nix
> @@ -60,16 +55,18 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Play audio files";
> -    homepage = "https://gitlab.gnome.org/GNOME/Incubator/decibels";
> -    changelog = "https://gitlab.gnome.org/GNOME/decibels/-/blob/${version}/NEWS?ref_type=tags";
> +    homepage = "https://gitlab.gnome.org/GNOME/decibels";
> +    changelog = "https://gitlab.gnome.org/GNOME/decibels/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
>      license = lib.licenses.gpl3Only;
> -    teams = [ lib.teams.gnome-circle ];
> +    teams = [ lib.teams.gnome lib.teams.gnome-circle ];

I think a `with lib.teams;` would be good here for readability.
