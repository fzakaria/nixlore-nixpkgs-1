From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 5.1.3 -> 5.1.4
Date: Tue, 05 Nov 2024 00:13:15 +0000
Message-ID: <353555.c2455961178@nixpkgs.nixlore.dev>
In-Reply-To: <353555@nixpkgs.nixlore.dev>
References: <353555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353555#issuecomment-2455961178
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-353555-to-release-24.05 origin/release-24.05
cd .worktree/backport-353555-to-release-24.05
git switch --create backport-353555-to-release-24.05
git cherry-pick -x 1d5b7e0099f70c6c43b1891f484133efc50e7c20
```
