From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: give neovim its own neovim.section.md
Date: Sun, 12 Jan 2025 05:38:33 +0000
Message-ID: <373090.rc1912371824@nixpkgs.nixlore.dev>
In-Reply-To: <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
References: <373090@nixpkgs.nixlore.dev> <373090.patch.ec51c28cbd6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373090#discussion_r1912371824
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -0,0 +1,107 @@
> [...]
> +      "asyncrun.toggleterm"
> +      "asyncrun.toggleterm2"
> +    ];
> +  };
> +```
> +
> +In rare cases, we might not want to actually test loading lua modules for a plugin. In those cases, we can disable `neovimRequireCheck` with `doCheck = false;`.
> +

```suggestion

Doing so will also prevent the plugin's test suite from running (if present).
```
