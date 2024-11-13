From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Wed, 13 Nov 2024 18:24:48 +0000
Message-ID: <355680.c2474408515@nixpkgs.nixlore.dev>
In-Reply-To: <355680@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#issuecomment-2474408515
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I add an overrided nvim-treesitter with all grammars. Today I added orgmode and it depends on nvim-treesitter with org grammar only. Then all other grammars disappeared because my nvim-treesitter is overrided.

Could you send an MRE flake please?
