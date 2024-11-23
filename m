From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvim-lsp-file-operations: init at 2024-10-24
Date: Sat, 23 Nov 2024 14:45:01 +0000
Message-ID: <358250.rc1855205815@nixpkgs.nixlore.dev>
In-Reply-To: <358250.patch.4fdc3370b7e1@nixpkgs.nixlore.dev>
References: <358250@nixpkgs.nixlore.dev> <358250.patch.4fdc3370b7e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358250#discussion_r1855205815
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1826,6 +1826,10 @@ in
>      ];
>    };
>  
> +  nvim-lsp-file-operations = super.nvim-lsp-file-operations.overrideAttrs {
> +    dependencies = [ self.plenary-nvim ];

```suggestion
    dependencies = [ self.plenary-nvim ];
    nvimRequireCheck = "lsp-file-operations";
```
