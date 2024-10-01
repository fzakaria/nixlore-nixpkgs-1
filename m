From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2024.8.6 -> 2024.9.27
Date: Tue, 01 Oct 2024 16:04:27 +0000
Message-ID: <345013.c2386413268@nixpkgs.nixlore.dev>
In-Reply-To: <345013@nixpkgs.nixlore.dev>
References: <345013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345013#issuecomment-2386413268
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-345013-to-release-24.05 origin/release-24.05
cd .worktree/backport-345013-to-release-24.05
git switch --create backport-345013-to-release-24.05
git cherry-pick -x 4be06021f3216e840a2452e94d65b2851c151832
```
