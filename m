From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cspell-nvim: init at 2024-11-21
Date: Fri, 10 Jan 2025 00:44:03 +0000
Message-ID: <372514.rc1909625328@nixpkgs.nixlore.dev>
In-Reply-To: <372514.patch.ed3bd8871ee7@nixpkgs.nixlore.dev>
References: <372514@nixpkgs.nixlore.dev> <372514.patch.ed3bd8871ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372514#discussion_r1909625328
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -829,6 +829,15 @@ in
> [...]
>  
> +  cpsell-nvim = super.cspell-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      diagnostics-nvim
> +      none-ls-nvim
> +      plenary-nvim
> +    ];
> +    nvimRequireCheck = "cspell";

```suggestion
```

Once above is fixed, you don't need to specify this.
