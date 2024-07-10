From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown: init at 2024-07-07
Date: Wed, 10 Jul 2024 09:34:08 +0000
Message-ID: <325112.c2220019701@nixpkgs.nixlore.dev>
In-Reply-To: <325112@nixpkgs.nixlore.dev>
References: <325112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325112#issuecomment-2220019701
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have a plugin named markdown.nvim so I use the name suggested in https://github.com/MeanderingProgrammer/markdown.nvim/?tab=readme-ov-file#lazynvim.

Thanks for the pointer. `render-markdown` makes sense and I am fine with using that for nixpkgs.
I would also suggest to the plugin author to rename his plugin to just that. Would make packaging simpler down the line (putting it on www.luarocks.org for instance). Or renaming it to nvim-markdown.
