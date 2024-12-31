From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: 0-unstable-2024-12-17 -> 2.3.2-unstable-2024-12-22
Date: Tue, 31 Dec 2024 01:29:53 +0000
Message-ID: <369544.rc1899873418@nixpkgs.nixlore.dev>
In-Reply-To: <369544.patch.15f7cc28f994@nixpkgs.nixlore.dev>
References: <369544@nixpkgs.nixlore.dev> <369544.patch.15f7cc28f994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369544#discussion_r1899873418
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
> @@ -7,19 +7,19 @@
>    vimUtils,
>  }:
>  let
> -  version = "0-unstable-2024-12-17";
> +  version = "2.3.2-unstable-2024-12-22";

We should use latest release instead of latest commit

https://github.com/vyfor/cord.nvim/releases
