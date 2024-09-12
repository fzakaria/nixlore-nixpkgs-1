From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "vimPlugins.nvim-treesitter: collate grammars"
Date: Thu, 12 Sep 2024 04:52:49 +0000
Message-ID: <341079.c2345269123@nixpkgs.nixlore.dev>
In-Reply-To: <341079@nixpkgs.nixlore.dev>
References: <341079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341079#issuecomment-2345269123
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For posterity, what do https://github.com/NixOS/nixpkgs/issues/332580 and https://github.com/NixOS/nixpkgs/pull/321550 have to do with https://github.com/NixOS/nixpkgs/pull/319233?

#319233 accidentally reverted #321550 and #321550 introduced a very annoying regression described in #332580. On every key press in nix file, there was an error emitted
