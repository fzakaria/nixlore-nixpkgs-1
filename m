From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-norg: init at 0.2.4-1
Date: Wed, 08 May 2024 05:09:02 +0000
Message-ID: <309935.c2099751130@nixpkgs.nixlore.dev>
In-Reply-To: <309935@nixpkgs.nixlore.dev>
References: <309935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309935#issuecomment-2099751130
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like it needs fixing for darwin (or mark it broken).

I'll look into fixing it later. I think we need to use the tree-sitter CLI and clang on Darwin.

> Hopefully this doesn't get picked up as a vimplugin because it's going to be confusing for users which grammar to install.

I haven't added a vimPlugin for it.
nvim-treesitter have dropped tree-sitter-norg on `main` though 🤷
