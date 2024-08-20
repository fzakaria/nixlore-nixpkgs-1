From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: 129.0.1 -> 129.0.2
Date: Tue, 20 Aug 2024 15:11:54 +0000
Message-ID: <336055.c2299103955@nixpkgs.nixlore.dev>
In-Reply-To: <336055@nixpkgs.nixlore.dev>
References: <336055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336055#issuecomment-2299103955
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-336055-to-release-24.05 origin/release-24.05
cd .worktree/backport-336055-to-release-24.05
git switch --create backport-336055-to-release-24.05
git cherry-pick -x 1014b8361377cd381b5d14da1d7d67d375f731b3 9f14bbaf957c5e56d68f866b3725d246d2a002d3
```
