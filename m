From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.arrow-nvim: init at 2024-04-19
Date: Sun, 21 Apr 2024 19:24:53 +0000
Message-ID: <302077.c2068172875@nixpkgs.nixlore.dev>
In-Reply-To: <302077@nixpkgs.nixlore.dev>
References: <302077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302077#issuecomment-2068172875
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmajid2301 sorry missed this one. it'll probably be easier to get your PR merged if the changes only include the new plugin

id remove the 2nd and 3rd commit, rebase your 1st commit to current master, and then copy _only_ the part of `generated.nix` that adds your new plugin

not sure if there's a better way that I'm missing, but that's essentially what I do. main difference is I follow the instructions here:

my current flow for adding a new plugin is basically following the instructions here: https://github.com/NixOS/nixpkgs/blob/f679db404cbf52dc264f018e1e21c2b73633aa59/doc/languages-frameworks/vim.section.md?plain=1#L250-L264

to only created the `generated.nix` for my single plugin, and copy/paste my added content into `vim-plugin-names` and `generated.nix` in the right spots
