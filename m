From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Sat, 24 Aug 2024 08:47:20 +0000
Message-ID: <319233.c2308216768@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2308216768
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak it changes the directory structure which causes rebuilds. I don't know how ofborg determines the number of rebuilds, but it isn't accurate here.
