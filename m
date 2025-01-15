From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc/neovim: better document the wrappers
Date: Wed, 15 Jan 2025 05:14:42 +0000
Message-ID: <373805.rc1915952196@nixpkgs.nixlore.dev>
In-Reply-To: <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev> <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805#discussion_r1915952196
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -33,6 +46,40 @@ neovim-qt.override {
> [...]
> +      '';
> +    }
> +    hex-nvim
> +  ];
> +}
> +```
> +
> +You can explore t configuration in the `nix repl` to discover these options and

```suggestion
You can explore the configuration in the `nix repl` to discover these options and
```
