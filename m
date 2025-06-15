From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: add yamlfmt
Date: Sun, 15 Jun 2025 10:10:59 +0000
Message-ID: <416115.c2973635350@nixpkgs.nixlore.dev>
In-Reply-To: <416115@nixpkgs.nixlore.dev>
References: <416115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416115#issuecomment-2973635350
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-416115-to-release-25.05 origin/release-25.05
cd .worktree/backport-416115-to-release-25.05
git switch --create backport-416115-to-release-25.05
git cherry-pick -x 66981875e8cb8ab8a4bd0eb54bd1371de91d084d 8ec23df6f6c8e647719cbbded5376fd83679a28b
```
