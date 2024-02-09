From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eza: 0.18.1 -> 0.18.2
Date: Fri, 09 Feb 2024 06:30:05 +0000
Message-ID: <287283.c1935401672@nixpkgs.nixlore.dev>
In-Reply-To: <287283@nixpkgs.nixlore.dev>
References: <287283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287283#issuecomment-1935401672
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-287283-to-release-23.11 origin/release-23.11
cd .worktree/backport-287283-to-release-23.11
git switch --create backport-287283-to-release-23.11
git cherry-pick -x 11922f0c8a28652319d056457ab8cc1f755c6bdd
```
