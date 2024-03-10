From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawd: init at 1.1.1
Date: Sun, 10 Mar 2024 13:55:32 +0000
Message-ID: <294723.rc1518860729@nixpkgs.nixlore.dev>
In-Reply-To: <294723.rc1518859722@nixpkgs.nixlore.dev>
References: <294723@nixpkgs.nixlore.dev> <294723.rc1518859722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294723#discussion_r1518860729
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gawd/default.nix b/pkgs/development/python-modules/gawd/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = [
> +    ruamel-yaml
> +  ];
> +

Fixed.
