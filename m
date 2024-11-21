From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.11.4 -> 2024.11.18
Date: Thu, 21 Nov 2024 12:55:56 +0000
Message-ID: <356945.c2491070407@nixpkgs.nixlore.dev>
In-Reply-To: <356945@nixpkgs.nixlore.dev>
References: <356945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356945#issuecomment-2491070407
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-356945-to-release-24.05 origin/release-24.05
cd .worktree/backport-356945-to-release-24.05
git switch --create backport-356945-to-release-24.05
git cherry-pick -x 216274522546630af9f24d220e77e9be4c03ef3d
```
