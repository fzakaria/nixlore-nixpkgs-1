From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix nvim-treesitter grammars update
Date: Mon, 16 Oct 2023 14:14:59 +0000
Message-ID: <261391.c1764577247@nixpkgs.nixlore.dev>
In-Reply-To: <261391@nixpkgs.nixlore.dev>
References: <261391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261391#issuecomment-1764577247
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe open a ticket, I think the 2nd update after the redirects could probably be eliminated + use `nix prefetch` and let the possibility to force a --refresh
