From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.qbittorrent-api: 2024.9.66 -> 2024.9.67
Date: Fri, 04 Oct 2024 18:52:00 +0000
Message-ID: <346410.c2394374570@nixpkgs.nixlore.dev>
In-Reply-To: <346410@nixpkgs.nixlore.dev>
References: <346410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346410#issuecomment-2394374570
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346410-to-release-24.05 origin/release-24.05
cd .worktree/backport-346410-to-release-24.05
git switch --create backport-346410-to-release-24.05
git cherry-pick -x b66edc389bf2c7707fc22ae227d36802b9e10530
```
