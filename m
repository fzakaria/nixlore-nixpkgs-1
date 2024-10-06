From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.67 -> 0.0.70
Date: Sun, 06 Oct 2024 10:37:25 +0000
Message-ID: <346822.c2395386797@nixpkgs.nixlore.dev>
In-Reply-To: <346822@nixpkgs.nixlore.dev>
References: <346822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346822#issuecomment-2395386797
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346822-to-release-24.05 origin/release-24.05
cd .worktree/backport-346822-to-release-24.05
git switch --create backport-346822-to-release-24.05
git cherry-pick -x 1c9844ef89eeca2da48c805545ddbab09c9ce5e2
```
