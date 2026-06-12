From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cable: init at 0.10.9
Date: Fri, 12 Jun 2026 23:15:21 +0000
Message-ID: <530353.rc3406706361@nixpkgs.nixlore.dev>
In-Reply-To: <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
References: <530353@nixpkgs.nixlore.dev> <530353.patch.2f34fbb6ae2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530353#discussion_r3406706361
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260612231521.dh_ENcG35V6D4ZIB89fqzyFnq-WL9LkkbQT6BT0aSJk@z>

> diff --git a/pkgs/by-name/ca/cable/package.nix b/pkgs/by-name/ca/cable/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-o5OsJ2mOUr+51C0oB3owKXDr9qvG+D7L07j6cGhrS1o=";
> +  };
> +
> +  pyproject = true;
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    qt6.wrapQtAppsHook

I think you should import `qtbase` instead of manually the hook.
