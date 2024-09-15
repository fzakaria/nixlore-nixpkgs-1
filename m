From: "aarnphm" <aarnphm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Sun, 15 Sep 2024 21:17:46 +0000
Message-ID: <339921.rc1760336990@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1760336990
X-GitHub-Login: aarnphm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/avante-nvim/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    hash = "sha256-8zTDGPnhNI2rQA0uJc8gQRj4JCyg+IkO/D3oHYy4f9U=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Neovim plugin designed to emulate the behaviour of the Cursor AI IDE";
> +    homepage = "https://github.com/yetone/avante.nvim";
> +    license = licenses.asl20;
> +    maintainers = with lib.maintainers; [ ttrei ];

```suggestion
    maintainers = with lib.maintainers; [ ttrei aarnphm ];
```
