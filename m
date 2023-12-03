From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireplumber: 0.4.16 -> 0.4.17
Date: Sun, 03 Dec 2023 22:30:58 +0000
Message-ID: <271915.c1837620695@nixpkgs.nixlore.dev>
In-Reply-To: <271915@nixpkgs.nixlore.dev>
References: <271915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271915#issuecomment-1837620695
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-271915-to-release-23.11 origin/release-23.11
cd .worktree/backport-271915-to-release-23.11
git switch --create backport-271915-to-release-23.11
git cherry-pick -x b3e348323eea142b8bdff8a4e693c7de8c8e5039
```
