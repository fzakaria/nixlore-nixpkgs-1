From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gen-nvim: init at 2024-05-03
Date: Fri, 23 Aug 2024 07:06:01 +0000
Message-ID: <309123.rc1728478516@nixpkgs.nixlore.dev>
In-Reply-To: <309123.patch.979e9693f1fd@nixpkgs.nixlore.dev>
References: <309123@nixpkgs.nixlore.dev> <309123.patch.979e9693f1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309123#discussion_r1728478516
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3971,6 +3971,18 @@ final: prev:
>      meta.homepage = "https://github.com/NTBBloodbath/galaxyline.nvim/";
>    };
>  
> +  gen-nvim = buildVimPlugin {
> +    pname = "gen.nvim";
> +    version = "2024-05-03";
> +    src = fetchFromGitHub {

It is probably a good idea to create a patch for curl binary [here](https://github.com/David-Kunz/gen.nvim/blob/c9a73d8c0d462333da6d2191806ff98f2884d706/lua/gen/init.lua#L46) and [here](https://github.com/David-Kunz/gen.nvim/blob/c9a73d8c0d462333da6d2191806ff98f2884d706/lua/gen/init.lua#L55). Here is an example how to do that: https://github.com/NixOS/nixpkgs/blob/a4638fa3cbec7bdd5a79b212a75f1dc00957e011/pkgs/applications/editors/vim/plugins/overrides.nix#L1311-L1317
