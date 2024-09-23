From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Mon, 23 Sep 2024 00:13:13 +0000
Message-ID: <302442.rc1770666027@nixpkgs.nixlore.dev>
In-Reply-To: <302442.rc1770650902@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev> <302442.rc1770650902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#discussion_r1770666027
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7443,7 +7443,7 @@ final: prev:
>      meta.homepage = "https://github.com/ii14/neorepl.nvim/";
>    };
>  
> -  neorg = buildVimPlugin {
> +  neorg = buildNeovimPlugin {

Interesting, so is this the new approach to prevent duplicating definitions in both areas? Or just a new way of linking a luaPackage to create the corresponding plugin from an existing derivation?
