From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: fix wrapper, 0.17.0 -> 0.18.2
Date: Fri, 19 Jul 2024 00:03:10 +0000
Message-ID: <325813.rc1683617519@nixpkgs.nixlore.dev>
In-Reply-To: <325813.rc1683566625@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev> <325813.rc1683566625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813#discussion_r1683617519
X-GitHub-Login: SamLukeYes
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

Anderson has explained it in https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1572699044, and I didn't change it.
