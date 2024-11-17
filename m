From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 11:38:25 +0000
Message-ID: <352277.rc1845416566@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.1f3f8e2cce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845416566
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -694,7 +757,17 @@ in
> [...]
> +  };
> +
> +  compe-latex-symbols = super.compe-latex-symbols.overrideAttrs {
> +    dependencies = [ self.nvim-compe ];
> +  };
> +
>    compe-tabnine = super.compe-tabnine.overrideAttrs {
> +    broken = true;

```suggestion
    meta.broken = true;
```
