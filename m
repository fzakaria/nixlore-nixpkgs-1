From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "vimPlugins.nvim-treesitter: collate grammars"
Date: Wed, 11 Sep 2024 23:05:48 +0000
Message-ID: <341079.c2344872708@nixpkgs.nixlore.dev>
In-Reply-To: <341079@nixpkgs.nixlore.dev>
References: <341079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341079#issuecomment-2344872708
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a straight up revert, yes? Im ok with that. It does cause weird things when multiple things add grammars because now you have 2 bundled grammar balls with the same name instead of just 1

The workaround added is ok I think? You likely know more about if thats a good solution or not than I do right now. Id like to see a fix get pushed to the nix grammar eventually for that.
