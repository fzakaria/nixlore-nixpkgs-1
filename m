From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: init at 2024-05-08
Date: Wed, 19 Jun 2024 14:17:44 +0000
Message-ID: <321030.rc1646291317@nixpkgs.nixlore.dev>
In-Reply-To: <321030.patch.ebfd3da415ae@nixpkgs.nixlore.dev>
References: <321030@nixpkgs.nixlore.dev> <321030.patch.ebfd3da415ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321030#discussion_r1646291317
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -60,6 +60,10 @@
>  , zsh
>  , # codeium-nvim dependencies
>    codeium
> +, # codesnap-nvim dependencies
> +  clang
> +, libclang

```suggestion
```

It might be useless to explicitly add `libclang` as that's handled automatically by `rustPlatform.bindgenHook`
