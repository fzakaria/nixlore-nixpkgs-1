From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 4.5.2 -> 4.5.4
Date: Mon, 28 Oct 2024 07:04:20 +0000
Message-ID: <348687.c2440710647@nixpkgs.nixlore.dev>
In-Reply-To: <348687@nixpkgs.nixlore.dev>
References: <348687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348687#issuecomment-2440710647
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348687-to-release-24.05 origin/release-24.05
cd .worktree/backport-348687-to-release-24.05
git switch --create backport-348687-to-release-24.05
git cherry-pick -x 780f641fb2a388d706dc751ca5458f261d393bbd
```
