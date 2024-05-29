From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make luaPackages.sqlite work out of the box
Date: Wed, 29 May 2024 22:12:35 +0000
Message-ID: <315732.c2138345389@nixpkgs.nixlore.dev>
In-Reply-To: <315732@nixpkgs.nixlore.dev>
References: <315732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315732#issuecomment-2138345389
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before this https://github.com/danielfalk/smart-open.nvim/ would complain about not being able to load sqlite even though I had installed the sqlite lua plugin via nix. After patching https://github.com/kkharji/sqlite.lua/blob/master/lua/sqlite/defs.lua, it works
