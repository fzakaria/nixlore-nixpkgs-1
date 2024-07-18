From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: fix wrapper, 0.17.0 -> 0.18.2
Date: Thu, 18 Jul 2024 22:23:41 +0000
Message-ID: <325813.rc1683566625@nixpkgs.nixlore.dev>
In-Reply-To: <325813.patch.633da8f7a0a0@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev> <325813.patch.633da8f7a0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813#discussion_r1683566625
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
> @@ -0,0 +1,124 @@
> [...]
> +      changelog = "https://github.com/xonsh/xonsh/raw/main/CHANGELOG.rst";
> +      license = with lib.licenses; [ bsd3 ];
> +      mainProgram = "xonsh";
> +      maintainers = with lib.maintainers; [ samlukeyes123 ];
> +    };
> +  };
> +in
> +pythonPackages.buildPythonPackage argset

why the let-in instead of defining it directly?
