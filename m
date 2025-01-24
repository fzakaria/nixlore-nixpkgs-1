From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: move non-github plugins to separate files
Date: Fri, 24 Jan 2025 14:00:12 +0000
Message-ID: <376366.rc1928719900@nixpkgs.nixlore.dev>
In-Reply-To: <376366.patch.90ba4a93ee4d@nixpkgs.nixlore.dev>
References: <376366@nixpkgs.nixlore.dev> <376366.patch.90ba4a93ee4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376366#discussion_r1928719900
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1580,9 +1584,7 @@ in
>      dependencies = [ self.plenary-nvim ];
>    };
>  
> -  lsp-progress-nvim = neovimUtils.buildNeovimPlugin {
> -    luaAttr = luaPackages.lsp-progress-nvim;
> -  };

dont see a corresponding file change with this.
