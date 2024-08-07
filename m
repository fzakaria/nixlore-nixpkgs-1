From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 126.0.2592.113 -> 127.0.2651.86
Date: Wed, 07 Aug 2024 20:39:28 +0000
Message-ID: <332421.c2274308740@nixpkgs.nixlore.dev>
In-Reply-To: <332421@nixpkgs.nixlore.dev>
References: <332421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332421#issuecomment-2274308740
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-332421-to-release-24.05 origin/release-24.05
cd .worktree/backport-332421-to-release-24.05
git switch --create backport-332421-to-release-24.05
git cherry-pick -x 1b3527465ad17d672e314978ed7c84db529130d7
```
