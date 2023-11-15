From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.molten-nvim: init at 2023-10-21
Date: Wed, 15 Nov 2023 19:09:56 +0000
Message-ID: <265423.rc1394663930@nixpkgs.nixlore.dev>
In-Reply-To: <265423.rc1386107196@nixpkgs.nixlore.dev>
References: <265423@nixpkgs.nixlore.dev> <265423.rc1386107196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265423#discussion_r1394663930
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -2077,12 +2099,12 @@
>    };
>    sql = buildGrammar {
>      language = "sql";
> -    version = "0.0.0+rev=caf2938";
> +    version = "0.0.0+rev=25be0b8";

segfault has been fixed, and tree-sitter-sql has published a new release. This will be picked up next time tree-sitter grammars get updated, no urgency on my side
