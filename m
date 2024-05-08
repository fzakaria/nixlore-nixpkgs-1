From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-norg: init at 0.2.4-1
Date: Wed, 08 May 2024 15:34:56 +0000
Message-ID: <309935.c2100858649@nixpkgs.nixlore.dev>
In-Reply-To: <309935@nixpkgs.nixlore.dev>
References: <309935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309935#issuecomment-2100858649
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sounds not easy. I am fine with merging it as broken for darwin. You do a lot already, maybe let darwin users fix it ?

`luarocks-build-treesitter-parser` will try to use the new `tree-sitter build` command if it detects a tree-sitter CLI installation,
so it shouldn't be too hard to get it working.

I've just pushed a change that [ought to fix it for darwin](https://github.com/nvim-neorocks/luarocks-build-treesitter-parser/actions/runs/8870583640/job/24352534463) :crossed_fingers:
