From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakefmt: init at 0.10.2
Date: Tue, 07 Jan 2025 13:22:14 +0000
Message-ID: <371774.rc1905448205@nixpkgs.nixlore.dev>
In-Reply-To: <371774.rc1905418453@nixpkgs.nixlore.dev>
References: <371774@nixpkgs.nixlore.dev> <371774.rc1905418453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371774#discussion_r1905448205
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakefmt/package.nix b/pkgs/by-name/sn/snakefmt/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    black
> +    click
> +    importlib-metadata
> +    toml
> +  ];
> +
> +  pythonImportsCheck = [ "snakefmt" ];
> +

The hook just checks that the version string is somewhere in the output of `--version`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/versionCheckHook/hook.sh#L10
