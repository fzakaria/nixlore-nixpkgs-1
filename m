From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2024-08-25
Date: Mon, 26 Aug 2024 05:23:08 +0000
Message-ID: <337299.rc1730681728@nixpkgs.nixlore.dev>
In-Reply-To: <337299.patch.651498a5902b@nixpkgs.nixlore.dev>
References: <337299@nixpkgs.nixlore.dev> <337299.patch.651498a5902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337299#discussion_r1730681728
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -9812,12 +9824,13 @@ final: prev:
>  
>    rest-nvim = buildNeovimPlugin {

`rest-nvim` build fails probably because it uses `luaPackages.rest-nvim`, which is not yet updated.
