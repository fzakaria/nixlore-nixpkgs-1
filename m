From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toot: 0.45.0 -> 0.47.0
Date: Wed, 27 Nov 2024 10:07:05 +0000
Message-ID: <359210.c2503456302@nixpkgs.nixlore.dev>
In-Reply-To: <359210@nixpkgs.nixlore.dev>
References: <359210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359210#issuecomment-2503456302
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-359210-to-release-24.05 origin/release-24.05
cd .worktree/backport-359210-to-release-24.05
git switch --create backport-359210-to-release-24.05
git cherry-pick -x 3b68f421f5c8464ff9a329faabe965b62f129e5a
```
