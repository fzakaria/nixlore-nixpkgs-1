From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.torch-geometric: init at 2.6.1, python312Packages.compressai: 1.2.4 -> 1.2.6
Date: Thu, 29 Oct 2026 00:38:34 +0000
Message-ID: <345934.rc4407552278@nixpkgs.nixlore.dev>
In-Reply-To: <345934.patch.3ca2a8c214b0@nixpkgs.nixlore.dev>
References: <345934@nixpkgs.nixlore.dev> <345934.patch.3ca2a8c214b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345934#discussion_r4407552278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-geometric/default.nix b/pkgs/development/python-modules/torch-geometric/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +      wandb
> +    ];
> +    dev = [
> +      ipython
> +      matplotlib-inline
> +      pre-commit
> +      torch-geometric
> +    ];

```suggestion
```
