From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: take into account plugin dependencies
Date: Fri, 14 Jun 2024 20:28:45 +0000
Message-ID: <319325.rc1640325045@nixpkgs.nixlore.dev>
In-Reply-To: <319325.rc1639201994@nixpkgs.nixlore.dev>
References: <319325@nixpkgs.nixlore.dev> <319325.rc1639201994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319325#discussion_r1640325045
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -13,6 +13,9 @@
>  neovim-unwrapped:
>  
>  let
> +  # inherit interpreter from neovim
> +  lua = neovim-unwrapped.lua;

Ah. Ok. Dont do this then XD
