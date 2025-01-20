From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Mon, 20 Jan 2025 21:31:44 +0000
Message-ID: <356517.c2603255796@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2603255796
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked yet but :h treesitter mentions `vim.treesitter.language.add('python', { path = "/path/to/python.so" })`, which we could add as a passthru.initLua.

That sounds like a good solution for parser dependencies.
It would not include queries that may be bundled with the package, but perhaps we don't want highlight/injection queries, etc. to be loaded unless explicitly requested by the user...
