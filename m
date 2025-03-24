From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 02:56:06 +0000
Message-ID: <392471.rc2009390099@nixpkgs.nixlore.dev>
In-Reply-To: <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.patch.06422e6363c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2009390099
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1232,11 +1232,6 @@ in
>      dependencies = [ self.plenary-nvim ];
>    };
>  
> -  # NOTE: this overrides a luaPackages-based plugin
> -  gitsigns-nvim = super.gitsigns-nvim.overrideAttrs {
> -    dependencies = [ self.plenary-nvim ];
> -  };

Before merging we should cross-reference each lua package, checking it declares the right dependencies
