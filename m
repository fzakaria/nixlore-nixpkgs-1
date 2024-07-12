From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-escpr2: 1.2.11 -> 1.2.12
Date: Fri, 12 Jul 2024 10:46:07 +0000
Message-ID: <325904.c2225312355@nixpkgs.nixlore.dev>
In-Reply-To: <325904@nixpkgs.nixlore.dev>
References: <325904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325904#issuecomment-2225312355
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-325904-to-release-24.05 origin/release-24.05
cd .worktree/backport-325904-to-release-24.05
git switch --create backport-325904-to-release-24.05
git cherry-pick -x 3996f01a89f48c9ff739f21e129cbf455bb5be43 b64581addf79987b3e94e2d20dd74a90540047bd
```
