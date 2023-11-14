From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pysuez: init at 0.2.0
Date: Tue, 14 Nov 2023 07:30:06 +0000
Message-ID: <266210.rc1392106398@nixpkgs.nixlore.dev>
In-Reply-To: <266210.rc1386346833@nixpkgs.nixlore.dev>
References: <266210@nixpkgs.nixlore.dev> <266210.rc1386346833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266210#discussion_r1392106398
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysuez/default.nix b/pkgs/development/python-modules/pysuez/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "pySuez";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Xgd0E/oFO2yyytBjuwr1vDJfKWC0Iw8P6GStCuCni/g=";
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

Removed, thanks.
