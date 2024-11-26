From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 14:59:49 +0000
Message-ID: <359307.rc1858706270@nixpkgs.nixlore.dev>
In-Reply-To: <359307.rc1858703634@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.rc1858703634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858706270
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -937,6 +955,12 @@ in
>      '';
>    };
>  
> +  darkearth-nvim = super.darkearth-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      lush-nvim

Yeah sorry, there's a bit of mixed usage in here that I wanted to cleanup in a general cleanup commit so I haven't been good about it
