From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: remove all cargoSha256 usage
Date: Tue, 02 Jul 2024 18:16:06 +0000
Message-ID: <323983.c2204004451@nixpkgs.nixlore.dev>
In-Reply-To: <323983@nixpkgs.nixlore.dev>
References: <323983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323983#issuecomment-2204004451
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, I am not sure if it's worth the rebuilding effort. Improvements like this can come atomically, like when updating that specific package.

I don't know about this. It feels like it's better to do a treewide into staging and let hydra take the hit once, rather than keep spending review time on it for random PRs. It will probably also make a higher percentage of new PRs use `cargoHash`, seeing how people often use another package as reference.
