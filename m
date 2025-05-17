From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eloquent: init at 1.2
Date: Sat, 17 May 2025 03:04:40 +0000
Message-ID: <406301.rc2093856106@nixpkgs.nixlore.dev>
In-Reply-To: <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
References: <406301@nixpkgs.nixlore.dev> <406301.patch.acc13227f63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406301#discussion_r2093856106
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/eloquent/package.nix b/pkgs/by-name/el/eloquent/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    appstream
> +    blueprint-compiler
> +    desktop-file-utils
> +    gjs
> +    gobject-introspection
> +    languagetool

used at build time?
