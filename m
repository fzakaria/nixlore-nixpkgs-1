From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 15:38:31 +0000
Message-ID: <282329.rc1460504329@nixpkgs.nixlore.dev>
In-Reply-To: <282329.rc1460477036@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.rc1460477036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460504329
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace 'DESTDIR      :=' "DESTDIR      := ${placeholder "out"}" \
> +      --replace 'prefix       := /usr/local' "prefix       := /usr"
> +    substituteInPlace share/mk/build-deps.mk \
> +      --replace 'PKGCONF              := pkgconf' "PKGCONF              := pkg-config"
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config

I wasn't aware of it at the time. I'm now using it.
