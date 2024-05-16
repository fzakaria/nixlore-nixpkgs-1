From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: fix suda-vim and update
Date: Thu, 16 May 2024 20:52:40 +0000
Message-ID: <312245.rc1604020508@nixpkgs.nixlore.dev>
In-Reply-To: <312245.rc1603952226@nixpkgs.nixlore.dev>
References: <312245@nixpkgs.nixlore.dev> <312245.rc1603952226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312245#discussion_r1604020508
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
> @@ -414,12 +414,12 @@
>    };
>    diff = buildGrammar {
>      language = "diff";
> -    version = "0.0.0+rev=710e881";

It's because the way versions are formatted are weird. It's something to look closely after the branch-off tho.
