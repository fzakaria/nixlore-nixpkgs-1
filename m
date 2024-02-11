From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Sun, 11 Feb 2024 00:33:53 +0000
Message-ID: <287864.rc1485387905@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1485387905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +  propagatedBuildInputs = [
> +    discordpy
> +    click
> +    braceexpand
> +    import-expression
> +  ];
> +  doCheck = false;

same here: https://github.com/Gorialis/jishaku/tree/master/tests
