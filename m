From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: Make thumbnailer file point to absolute path
Date: Sun, 15 Sep 2024 00:44:28 +0000
Message-ID: <340625.c2351254642@nixpkgs.nixlore.dev>
In-Reply-To: <340625@nixpkgs.nixlore.dev>
References: <340625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340625#issuecomment-2351254642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-340625-to-release-24.05 origin/release-24.05
cd .worktree/backport-340625-to-release-24.05
git switch --create backport-340625-to-release-24.05
git cherry-pick -x 8ce371c4840c624f49796e32913287ae94092038
```
