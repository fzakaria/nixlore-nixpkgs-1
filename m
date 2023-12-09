From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {ungoogled-,}chromium,chromedriver: 119.0.6045.199/105 -> 120.0.6099.71
Date: Sat, 09 Dec 2023 11:30:54 +0000
Message-ID: <272487.c1848381116@nixpkgs.nixlore.dev>
In-Reply-To: <272487@nixpkgs.nixlore.dev>
References: <272487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272487#issuecomment-1848381116
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-272487-to-release-23.05 origin/release-23.05
cd .worktree/backport-272487-to-release-23.05
git switch --create backport-272487-to-release-23.05
git cherry-pick -x ca726d0a8a74bd04568357eee27e6d4ccbdd5733 db8b5f058ef1e7809f5838e86ade81483d304d42 4a34a5f2d4587892bdc1df6cde4cd1b6c285bdbe
```
