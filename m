From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: update on 2024-08-25
Date: Mon, 02 Sep 2024 11:30:52 +0000
Message-ID: <337299.rc1740762155@nixpkgs.nixlore.dev>
In-Reply-To: <337299.rc1730681728@nixpkgs.nixlore.dev>
References: <337299@nixpkgs.nixlore.dev> <337299.rc1730681728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337299#discussion_r1740762155
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -9812,12 +9824,13 @@ final: prev:
>  
>    rest-nvim = buildNeovimPlugin {

If it is not really possible to update `luaPackages.rest-nvim`, maybe drop related to the plugin changes manually? Later it can be updated in a separate PR.
