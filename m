From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Fri, 22 Mar 2024 15:50:03 +0000
Message-ID: <289190.c2015384153@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-2015384153
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-289190-to-release-23.11 origin/release-23.11
cd .worktree/backport-289190-to-release-23.11
git switch --create backport-289190-to-release-23.11
git cherry-pick -x b89f66b768e1e551bebb1f71f440b0bc4dba00ee 8837f2fef288bf04e54f1d6fd6a777e6cae8c00b
```
