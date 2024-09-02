From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Mon, 02 Sep 2024 23:00:22 +0000
Message-ID: <332580.c2325364470@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2325364470
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think the current set of queries that WAS being used are literally the queries in the nvim-treesitter repo itself?

They werent being included with the grammars and they were using the ones from nvim-treesitter likely to avoid such issues

Reverting would mean no queries for parsers without queries in nvim-treesitter, but possible issues with different queries for parsers with both.

Is there any easy way to solve this?
