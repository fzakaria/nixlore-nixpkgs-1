From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jishaku: init at 2.5.2
Date: Sun, 11 Feb 2024 00:34:25 +0000
Message-ID: <287864.rc1485388047@nixpkgs.nixlore.dev>
In-Reply-To: <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
References: <287864@nixpkgs.nixlore.dev> <287864.patch.267ec7909fb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287864#discussion_r1485388047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "jishaku"
> +    "jishaku.repl"
> +    "jishaku.features"
> +  ];
> +  meta = {
> +    description = "A debugging and testing cog for discord.py bots";
> +    homepage = "https://jishaku.readthedocs.io/en/latest";
> +    maintainers = with lib.maintainers; [ lychee ];

```suggestion
    mainProgram = "jishaku";
    maintainers = with lib.maintainers; [ lychee ];
```
