From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.05] grafana-loki,promtail: 2.8.4 -> 2.8.6
Date: Thu, 19 Oct 2023 09:04:37 +0000
Message-ID: <261891.c1770379361@nixpkgs.nixlore.dev>
In-Reply-To: <261891@nixpkgs.nixlore.dev>
References: <261891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261891#issuecomment-1770379361
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-261891-to-release-23.05 origin/release-23.05
cd .worktree/backport-261891-to-release-23.05
git checkout -b backport-261891-to-release-23.05
ancref=$(git merge-base 80c1aab725151632ddc2a20caeb914e76dd0673c 5b71c3c14ca41b2fe9ed64ed59dfedd612f190d0)
git cherry-pick -x $ancref..5b71c3c14ca41b2fe9ed64ed59dfedd612f190d0
```
