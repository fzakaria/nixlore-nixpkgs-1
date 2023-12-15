From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Fri, 15 Dec 2023 00:21:30 +0000
Message-ID: <272997.rc1427429075@nixpkgs.nixlore.dev>
In-Reply-To: <272997.rc1421812860@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.rc1421812860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1427429075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/wrapper.nix b/pkgs/development/python-modules/dnf4/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -R ${dnf4-unwrapped}/* $out/
> +    mkdir -p $py
> +    cp -R ${dnf4-unwrapped.py}/* $py/
> +    mkdir -p $man
> +    cp -R ${dnf4-unwrapped.man}/* $man/

then we keep the cp for now unless someone else finds a good solution
