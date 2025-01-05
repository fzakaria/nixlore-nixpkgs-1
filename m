From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/periodic-merge: merge merge-base into haskell-updates
Date: Sun, 05 Jan 2025 14:02:13 +0000
Message-ID: <367709.c2571637202@nixpkgs.nixlore.dev>
In-Reply-To: <367709@nixpkgs.nixlore.dev>
References: <367709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367709#issuecomment-2571637202
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like my fear were warranted. The workflow [merged](https://github.com/NixOS/nixpkgs/commit/92e802b6a97d535570efc47bd4300862b2611b5b) e554bf17658bd1bfe393dcaca8b8eee6014ddfa1 into haskell-updates which is an ancestor of `staging` at the time of the merge (eb439c03f4bd6332f3126c8a6e7f6d1cec086381). Despite that, the GitHub UI adds a ton of commits to the PR view (#371032, edit: I've since reset the UI so it may no longer be visible, but will surely happen again).

I know that you can fix this by opening the base branch dropdown menu and selecting the same target branch again. I must say I don't really understand why this is a problem in this situation, but wasn't a problem when we'd target master and merge the current HEAD of master into haskell-updates. Why does GitHub update the head of the base branch for the comparison in one case, but not in the other?
