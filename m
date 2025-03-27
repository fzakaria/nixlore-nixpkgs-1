From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chalk: init at 1.29.4
Date: Thu, 27 Mar 2025 16:37:47 +0000
Message-ID: <393146.rc2017083750@nixpkgs.nixlore.dev>
In-Reply-To: <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
References: <393146@nixpkgs.nixlore.dev> <393146.patch.57d927ab1c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393146#discussion_r2017083750
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chalk/package.nix b/pkgs/by-name/ch/chalk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +  chalkHashByNixSystem = {
> +    "aarch64-darwin" = "sha256-zHPfyeHdHfbxrUhjLJHbLkeuu7WwK4jtYX7bk5wimX0=";
> +    "x86_64-darwin" = "sha256-D6lBrnBlD+OU5kQv6b6BzK+u7vB91rTtYpz8iBUeWdA=";
> +    "aarch64-linux" = "sha256-XHaCLxVJbXjPILczDGWLFqP0q/nBO5O2A9lghkvM474=";
> +    "x86_64-linux" = "sha256-hlNljLJm+m7l+Djni+ATKyWKSGKSDP0YN3CuJ4fXmWg=";
> +  };
> +  chalkHash = chalkHashByNixSystem."${stdenv.system}";

https://github.com/NixOS/nixpkgs/issues/27069
