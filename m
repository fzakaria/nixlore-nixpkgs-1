From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2024.9.346 -> 2024.11.309
Date: Tue, 26 Nov 2024 18:18:32 +0000
Message-ID: <358952.c2501636260@nixpkgs.nixlore.dev>
In-Reply-To: <358952@nixpkgs.nixlore.dev>
References: <358952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358952#issuecomment-2501636260
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-358952-to-release-24.05 origin/release-24.05
cd .worktree/backport-358952-to-release-24.05
git switch --create backport-358952-to-release-24.05
git cherry-pick -x 94b04b2a93bfc3e73b646ed96a9a3f532567271d
```
