From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vectorcode-nvim: init at 0.6.10
Date: Mon, 02 Jun 2025 23:56:27 +0000
Message-ID: <413395.rc2122353850@nixpkgs.nixlore.dev>
In-Reply-To: <413395.patch.6b8541bf625f@nixpkgs.nixlore.dev>
References: <413395@nixpkgs.nixlore.dev> <413395.patch.6b8541bf625f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413395#discussion_r2122353850
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "vectorcode.nvim";
> +
> +  sourceRoot = "${src.name}/plugin";
> +
> +  dependencies = [
> +    vectorcode
> +    vimPlugins.plenary-nvim
> +  ];

`vectorcode` is already in `buildInputs`
```suggestion
  dependencies = [ vimPlugins.plenary-nvim ];
```
