From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Fri, 12 Jul 2024 00:01:00 +0000
Message-ID: <294416.rc1674834347@nixpkgs.nixlore.dev>
In-Reply-To: <294416.r2173332135@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev> <294416.r2173332135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1674834347
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/celeste/mons/default.nix b/pkgs/tools/games/celeste/mons/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    tqdm
> +    xxhash
> +    pyyaml
> +    urllib3
> +    platformdirs
> +  ];
> +
> +  passthru.updateScript = [ update-python-libraries (toString ./.) ];

```suggestion
```
We have already set `updateScript` in `buildPythonApplication`.
https://github.com/NixOS/nixpkgs/blob/e4139c0b6f2014beb41c099149f6ae447ba5bfb3/pkgs/development/interpreters/python/mk-python-derivation.nix#L222-L224
