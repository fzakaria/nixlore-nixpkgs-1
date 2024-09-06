From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.kaleido Re-enable on Darwin
Date: Fri, 06 Sep 2024 20:15:29 +0000
Message-ID: <339876.c2334747486@nixpkgs.nixlore.dev>
In-Reply-To: <339876@nixpkgs.nixlore.dev>
References: <339876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339876#issuecomment-2334747486
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339876-to-release-24.05 origin/release-24.05
cd .worktree/backport-339876-to-release-24.05
git switch --create backport-339876-to-release-24.05
git cherry-pick -x 6dddcdb7ec7f24f02c3d160979c34dd013ac410d
```
