From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Tue, 28 May 2024 07:05:31 +0000
Message-ID: <314775.c2134490034@nixpkgs.nixlore.dev>
In-Reply-To: <314775@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#issuecomment-2134490034
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-314775-to-release-23.11 origin/release-23.11
cd .worktree/backport-314775-to-release-23.11
git switch --create backport-314775-to-release-23.11
git cherry-pick -x a7441feb23f2ba370fb3ae130f51113c5c72b8f2 5cd7bbe6fef246db9c1e3cbbd4e26c45f8c13074 30dac56dab94c3dfbf50cd18c0003cf2d87839c1
```
