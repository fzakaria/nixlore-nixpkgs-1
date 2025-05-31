From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{devedition,beta}{,-bin}-unwrapped: 140.0b2 -> 140.0b3
Date: Sat, 31 May 2025 15:59:02 +0000
Message-ID: <412696.c2925368095@nixpkgs.nixlore.dev>
In-Reply-To: <412696@nixpkgs.nixlore.dev>
References: <412696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412696#issuecomment-2925368095
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-412696-to-release-24.11 origin/release-24.11
cd .worktree/backport-412696-to-release-24.11
git switch --create backport-412696-to-release-24.11
git cherry-pick -x 1afd346907f3801b240d4b296432ddb41f3eb539 fafa423fd14a7a662ecb590f17e69c1384f46388 39b24cd703299afed4f3654ac736e1d1a88e76c3
```
