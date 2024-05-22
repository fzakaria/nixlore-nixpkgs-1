From: "rmgpinto" <rmgpinto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neotree-nvim: init at 2024-05-22
Date: Wed, 22 May 2024 08:02:19 +0000
Message-ID: <313593.rc1609484382@nixpkgs.nixlore.dev>
In-Reply-To: <313593.rc1609479268@nixpkgs.nixlore.dev>
References: <313593@nixpkgs.nixlore.dev> <313593.rc1609479268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313593#discussion_r1609484382
X-GitHub-Login: rmgpinto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -6985,6 +6985,18 @@ final: prev:
> [...]
> +      owner = "nvim-neotree";
> +      repo = "neotree.nvim";
> +      rev = "29f7c215332ba95e470811c380ddbce2cebe2af4";
> +      sha256 = "1k3fhgpakr1b8x9fk7sq699h3479k8x9yc3jbq7xq2jk7p0n4m62";
> +    };
> +    meta.homepage = "https://github.com/nvim-neo-tree/neo-tree.nvim/";
> +  };
> +

You're right, I missed that on `search.nixos.org`
