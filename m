From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Sun, 04 May 2025 23:47:14 +0000
Message-ID: <404226.rc2072743922@nixpkgs.nixlore.dev>
In-Reply-To: <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev> <404226.patch.d596e607f805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#discussion_r2072743922
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -0,0 +1,93 @@
> [...]
> +      gnupg
> +      libgpg-error
> +      gpgme
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];

```suggestion
    ];
```
