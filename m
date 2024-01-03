From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.13.4 -> 0.13.6
Date: Wed, 03 Jan 2024 14:22:51 +0000
Message-ID: <272695.c1875451739@nixpkgs.nixlore.dev>
In-Reply-To: <272695@nixpkgs.nixlore.dev>
References: <272695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272695#issuecomment-1875451739
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272695-to-release-23.11 origin/release-23.11
cd .worktree/backport-272695-to-release-23.11
git switch --create backport-272695-to-release-23.11
git cherry-pick -x 9537456726a36f45351cff630f167e1d2e76798b
```
