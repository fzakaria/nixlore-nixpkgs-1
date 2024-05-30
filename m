From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdt: init at 0.8.1
Date: Thu, 30 May 2024 18:04:55 +0000
Message-ID: <315942.rc1621225602@nixpkgs.nixlore.dev>
In-Reply-To: <315942.patch.7f3fcae7214f@nixpkgs.nixlore.dev>
References: <315942@nixpkgs.nixlore.dev> <315942.patch.7f3fcae7214f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315942#discussion_r1621225602
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdt/package.nix b/pkgs/by-name/md/mdt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "henriklovhaug";
> +    repo = "md-tui";
> +    rev = "v${version}";
> +    hash = "sha256-R6HTdNoPMlfC644AhGFfCLPojm3O2DXpmtSy1S9MCz4=";
> +  };
> +
> +  cargoHash = "sha256-GgwC25mrEePAT5PlNypyPo5qy9mC+lxVwOG1YozAicw=";
> +

```suggestion
    buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
```
