From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: 0.40 -> 0.41
Date: Thu, 26 Sep 2024 08:54:13 +0000
Message-ID: <344501.c2376352448@nixpkgs.nixlore.dev>
In-Reply-To: <344501@nixpkgs.nixlore.dev>
References: <344501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344501#issuecomment-2376352448
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344501-to-release-24.05 origin/release-24.05
cd .worktree/backport-344501-to-release-24.05
git switch --create backport-344501-to-release-24.05
git cherry-pick -x 9ae5068b42afbe1e43276750fa302406cec3a5aa
```
