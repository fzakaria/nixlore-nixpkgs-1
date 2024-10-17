From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Thu, 17 Oct 2024 05:33:05 +0000
Message-ID: <348105.rc1804133107@nixpkgs.nixlore.dev>
In-Reply-To: <348105.r2374194225@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.r2374194225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1804133107
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1218,6 +1223,18 @@ final: prev:
>      meta.homepage = "https://github.com/APZelos/blamer.nvim/";
>    };
>  
> +  blink-cmp = buildVimPlugin {

Since you are not using this nix expression anymore (in `overrides.nix` you don't have `super.blink-cmp.overrideAttrs` which is perfectly fine), this can be removed.
