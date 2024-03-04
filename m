From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Mon, 04 Mar 2024 16:04:14 +0000
Message-ID: <293107.rc1511404777@nixpkgs.nixlore.dev>
In-Reply-To: <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1511404777
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-3s0KN06RivCN4G5/LZf+r7GtAlKwqRuZwUtrY2T2Bew=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cython
> +    setuptools
> +    setuptools-scm
> +    wheel

I suspect `wheel` can be removed here as well.
