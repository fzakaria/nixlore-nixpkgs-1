From: "aarnphm" <aarnphm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Mon, 04 Nov 2024 00:37:38 +0000
Message-ID: <353494.rc1827105413@nixpkgs.nixlore.dev>
In-Reply-To: <353494.patch.cc3c24dde358@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.patch.cc3c24dde358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1827105413
X-GitHub-Login: aarnphm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -163,14 +163,71 @@ in
> [...]
> -    dependencies = with self; [
> -      dressing-nvim
> -      nui-nvim
> -      nvim-treesitter
> -      plenary-nvim
> -    ];
> -  };
> +  avante-nvim =

quick question, why do we derive away from other plugins?

afaict every other plugin is using overrideAttrs? Wouldn't this make it easier to maintain with what we have like before?
