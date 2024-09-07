From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.diohsc: unbreak
Date: Sat, 07 Sep 2024 17:46:41 +0000
Message-ID: <339302.c2336234837@nixpkgs.nixlore.dev>
In-Reply-To: <339302@nixpkgs.nixlore.dev>
References: <339302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339302#issuecomment-2336234837
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

1. Please retarget this PR at the haskell-updates branch. (Be sure to mark as draft during the branch switch because that sometimes creates mass pings.)
2. Optional: run maintainers/scripts/haskell/regenerate-hackage-packages.nix in your commit, so that all changes go together.
3. Optional: Elaborate the comment a bit. E.g. when this override was added or when the override can be removed. (But I guess with a bit of thinking the current comment is okay.)
