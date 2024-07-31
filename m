From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-chrome: 127.0.6533.72 -> 127.0.6533.88
Date: Wed, 31 Jul 2024 19:25:58 +0000
Message-ID: <331348.rc1699001075@nixpkgs.nixlore.dev>
In-Reply-To: <331348.rc1698996326@nixpkgs.nixlore.dev>
References: <331348@nixpkgs.nixlore.dev> <331348.rc1698996326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331348#discussion_r1699001075
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -1,83 +1,185 @@
> [...]
>    buildInputs = [
> -    # needed for GSETTINGS_SCHEMAS_PATH
> -    gsettings-desktop-schemas glib gtk3
> -
>      # needed for XDG_ICON_DIRS
>      adwaita-icon-theme
> +    glib
> +    gtk3

Done, good call.
