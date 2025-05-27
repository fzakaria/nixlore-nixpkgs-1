From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.117.1 -> 1.118.0
Date: Tue, 27 May 2025 18:48:56 +0000
Message-ID: <411225.c2913587276@nixpkgs.nixlore.dev>
In-Reply-To: <411225@nixpkgs.nixlore.dev>
References: <411225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411225#issuecomment-2913587276
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-411225-to-release-25.05 origin/release-25.05
cd .worktree/backport-411225-to-release-25.05
git switch --create backport-411225-to-release-25.05
git cherry-pick -x c74fb2058ffb365e61b053dc42534bab8aba679d
```
