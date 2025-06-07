From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Sat, 07 Jun 2025 20:35:51 +0000
Message-ID: <414010.rc2134139790@nixpkgs.nixlore.dev>
In-Reply-To: <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev> <414010.patch.ffbd6bdb409c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#discussion_r2134139790
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-9iXz4MjgG4VlystZZIKOheK4hYuz6lRXPivy+1K+cYs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    appstream

Why are pkg-config and appstream needed? They weren't in my package, and mine worked fine.
