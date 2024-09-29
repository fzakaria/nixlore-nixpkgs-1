From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovimUtils: make installing queries in treesitter grammars optional
Date: Sun, 29 Sep 2024 23:29:42 +0000
Message-ID: <344849.r2336039759@nixpkgs.nixlore.dev>
In-Reply-To: <344849@nixpkgs.nixlore.dev>
References: <344849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344849#pullrequestreview-2336039759
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Other than removing the unnecessary `gnused`, potentially enabling `installQueries` for the languages not officially supported by nvim-treesitter, and possibly adding tests, none of which are blocking, this PR looks good to me and the motivation is now clear.

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
