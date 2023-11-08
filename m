From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pysuez: init at 0.2.0
Date: Wed, 08 Nov 2023 10:13:01 +0000
Message-ID: <266210.rc1386346833@nixpkgs.nixlore.dev>
In-Reply-To: <266210.patch.6c6f2931e4dc@nixpkgs.nixlore.dev>
References: <266210@nixpkgs.nixlore.dev> <266210.patch.6c6f2931e4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266210#discussion_r1386346833
X-GitHub-Login: mweinelt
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

```suggestion
```

Passing `wheel` is almost certainly unnecessary. Projects cargo cult this requirement after setuptools mistakenly showed it in an example.
