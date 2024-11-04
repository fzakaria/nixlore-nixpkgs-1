From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Mon, 04 Nov 2024 20:00:36 +0000
Message-ID: <353494.rc1828309437@nixpkgs.nixlore.dev>
In-Reply-To: <353494.rc1827105413@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.rc1827105413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1828309437
X-GitHub-Login: PerchunPak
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

> cargoHash will have to be updated manually.

This would be really annoying, maybe return to the previous method but just add an update script?
