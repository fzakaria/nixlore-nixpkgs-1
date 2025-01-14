From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Tue, 14 Jan 2025 13:25:21 +0000
Message-ID: <353386.rc1914805896@nixpkgs.nixlore.dev>
In-Reply-To: <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.patch.8fa08cdc675e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1914805896
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +      python3Packages.pydantic
> +      python3Packages.pydantic-settings
> +      python3Packages.httpx
> +      python3Packages.textual-autocomplete
> +      python3Packages.textual
> +    ]
> +    ++ python3Packages.httpx.optional-dependencies.brotli
> +    ++ python3Packages.textual.optional-dependencies.syntax;

You should probably include `xorg.xdb` so [X resources themes](https://github.com/darrenburns/posting/blob/main/docs/guide/themes.md#x-resources-themes) can work
