From: "grahamnorris" <grahamnorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashgbx: init at 3.37
Date: Thu, 02 May 2024 08:22:37 +0000
Message-ID: <291763.rc1587250677@nixpkgs.nixlore.dev>
In-Reply-To: <291763.rc1586930574@nixpkgs.nixlore.dev>
References: <291763@nixpkgs.nixlore.dev> <291763.rc1586930574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291763#discussion_r1587250677
X-GitHub-Login: grahamnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ''
> +      install -D FlashGBX/res/icon.png $out/share/icons/hicolor/256x256/apps/flashgbx.png
> +  '';
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = [
> +    python3Packages.setuptools

Included in the latest push.
