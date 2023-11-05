From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 05 Nov 2023 19:18:11 +0000
Message-ID: <261103.rc1382630604@nixpkgs.nixlore.dev>
In-Reply-To: <261103.rc1382609575@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.rc1382609575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1382630604
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    nodejs
> +    nodePackages.neovim
> +    ripgrep
> +    tree-sitter
> +    unzip
> +  ];
> +
> +  nvimAlias = nvimAlias;

Ah, thanks!
