From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.middleclass: build from lua package; vimPlugins.{animation,windows}-nvim: fix deps
Date: Fri, 23 Aug 2024 08:39:32 +0000
Message-ID: <312311.rc1728604830@nixpkgs.nixlore.dev>
In-Reply-To: <312311.rc1728502152@nixpkgs.nixlore.dev>
References: <312311@nixpkgs.nixlore.dev> <312311.rc1728502152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312311#discussion_r1728604830
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1006,6 +1010,8 @@
>      meta.maintainers = with lib.maintainers; [ vcunat ];
>    };
>  
> +  middleclass = neovimUtils.buildNeovimPlugin { luaAttr = "middleclass"; };

Thanks for letting me know this exists!
