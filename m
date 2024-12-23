From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wemeet: init at 3.19.2.400
Date: Mon, 23 Dec 2024 02:30:33 +0000
Message-ID: <360662.rc1895170797@nixpkgs.nixlore.dev>
In-Reply-To: <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
References: <360662@nixpkgs.nixlore.dev> <360662.patch.e8ed7dfea670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360662#discussion_r1895170797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +    mkdir -p $out/lib/translations
> +    ln -s $out/translations/qtwebengine_locales $out/lib/translations/qtwebengine_locales
> +
> +    runHook postInstall
> +  '';
> +
> +  # set LP_NUM_THREADS limit the number of cores used by rendering
> +  # set XDG_SESSION_TYPE; set EGL_PLATFORM; unset WAYLAND_DISPLAY getting border shadows to work

Isn't that forcing xwayland?
