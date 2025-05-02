From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Fri, 02 May 2025 17:03:19 +0000
Message-ID: <386514.rc2071904722@nixpkgs.nixlore.dev>
In-Reply-To: <386514.patch.2f84e6ba2641@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev> <386514.patch.2f84e6ba2641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#discussion_r2071904722
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-mahjongg/package.nix b/pkgs/by-name/gn/gnome-mahjongg/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Disassemble a pile of tiles by removing matching pairs";
>      mainProgram = "gnome-mahjongg";
>      teams = [ teams.gnome ];
> -    license = licenses.gpl3Plus;
> +    license = licenses.gpl2Plus;

Checked that this is correct with [upstream](https://gitlab.gnome.org/GNOME/gnome-mahjongg/-/blob/master/COPYING?ref_type=heads) ✅
