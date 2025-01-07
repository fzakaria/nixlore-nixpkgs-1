From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakefmt: init at 0.10.2
Date: Tue, 07 Jan 2025 13:17:15 +0000
Message-ID: <371774.rc1905442157@nixpkgs.nixlore.dev>
In-Reply-To: <371774.rc1905418453@nixpkgs.nixlore.dev>
References: <371774@nixpkgs.nixlore.dev> <371774.rc1905418453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371774#discussion_r1905442157
X-GitHub-Login: jolars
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

Thanks! Added our suggestions. I was worried that it was a problem if `--version` printed more info than just the version, but I guess not?
