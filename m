From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: make shell.nix files not use top-level `with` statement
Date: Wed, 17 Jul 2024 15:45:29 +0000
Message-ID: <327553.c2233634248@nixpkgs.nixlore.dev>
In-Reply-To: <327553@nixpkgs.nixlore.dev>
References: <327553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327553#issuecomment-2233634248
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see any imports, leading me to believe that this was used for `nix-shell` usage in the directory only.

I've updated the PR headmatter with my best attempt to find maintainers.
