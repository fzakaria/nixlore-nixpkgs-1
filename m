From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sat, 28 Sep 2024 18:46:41 +0000
Message-ID: <344849.r2335391837@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#pullrequestreview-2335391837
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems to work with my configuration but my configuration was working already.

I read https://github.com/NixOS/nixpkgs/issues/332580 and https://github.com/NixOS/nixpkgs/pull/321550 but it's still not clear to me exactly what is going on, perhaps you could give a succinct explanation?

My understanding is `nu`, `koka`, and the built-in grammars are special, why is `installQueries` not set to true for these grammars by default?

Could you add a test in `pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix`? This would clarify what bug this PR addresses with a minimum working example and make sure it doesn't arise again in the future.
