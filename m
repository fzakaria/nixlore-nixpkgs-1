From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.freud: init at 3.0.0
Date: Sun, 26 May 2024 15:45:21 +0000
Message-ID: <313079.rc1615251959@nixpkgs.nixlore.dev>
In-Reply-To: <313079.rc1615224693@nixpkgs.nixlore.dev>
References: <313079@nixpkgs.nixlore.dev> <313079.rc1615224693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313079#discussion_r1615251959
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rowan/default.nix b/pkgs/development/python-modules/rowan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "rowan";
> +    rev = "v${version}";
> +    hash = "sha256-klIqyX04w1xYmYtAbLF5jwpcJ83oKOaENboxyCL70EY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

> Why do we need wheel here?

You are right :) `nix-init` added it, and it builds without it.
