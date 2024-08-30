From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura: 0.5.6 -> 0.5.8, all plugins updated
Date: Fri, 30 Aug 2024 11:40:18 +0000
Message-ID: <337383.rc1738475213@nixpkgs.nixlore.dev>
In-Reply-To: <337383.patch.b5fae886435c@nixpkgs.nixlore.dev>
References: <337383@nixpkgs.nixlore.dev> <337383.patch.b5fae886435c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337383#discussion_r1738475213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/cb/default.nix b/pkgs/applications/misc/zathura/cb/default.nix
> @@ -9,22 +9,26 @@
> [...]
>  
>    nativeBuildInputs = [
>      meson
>      ninja
>      pkg-config
>      gettext
> +    desktop-file-utils
> +    appstream-glib

appstream-glib goes into buildInputs
