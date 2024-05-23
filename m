From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: 0.3.15 -> 0.3.16
Date: Thu, 23 May 2024 09:10:11 +0000
Message-ID: <313916.c2126613597@nixpkgs.nixlore.dev>
In-Reply-To: <313916@nixpkgs.nixlore.dev>
References: <313916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313916#issuecomment-2126613597
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313916-to-release-24.05 origin/release-24.05
cd .worktree/backport-313916-to-release-24.05
git switch --create backport-313916-to-release-24.05
git cherry-pick -x 50857283418492f3ecbd43ab5034dedf79c7409a
```
