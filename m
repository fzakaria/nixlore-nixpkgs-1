From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx-gui: init at 0.1.1
Date: Tue, 20 Feb 2024 08:56:13 +0000
Message-ID: <289576.rc1495451283@nixpkgs.nixlore.dev>
In-Reply-To: <289576.rc1495073700@nixpkgs.nixlore.dev>
References: <289576@nixpkgs.nixlore.dev> <289576.rc1495073700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289576#discussion_r1495451283
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    appstream-glib
> +    desktop-file-utils
> +    gobject-introspection
> +    meson
> +    ninja
> +    pkg-config
> +    python3

Many thanks for that. That's a much better solution.
