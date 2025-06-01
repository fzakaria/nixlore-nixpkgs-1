From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] doc: fix pypy39 removal
Date: Sun, 01 Jun 2025 13:53:15 +0000
Message-ID: <412950.c2927259959@nixpkgs.nixlore.dev>
In-Reply-To: <412950@nixpkgs.nixlore.dev>
References: <412950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412950#issuecomment-2927259959
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, correct, this only affects CI, which builds against the pinned nixpkgs. hydra will still build against the 24.11 nixpkgs, so the table (in the released manual) should still be alright. It would be wrong for local development in `devmode`, though.
