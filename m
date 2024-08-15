From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatpak: 1.14.8 -> 1.14.10
Date: Thu, 15 Aug 2024 09:26:00 +0000
Message-ID: <334701.c2290960798@nixpkgs.nixlore.dev>
In-Reply-To: <334701@nixpkgs.nixlore.dev>
References: <334701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334701#issuecomment-2290960798
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334701-to-release-24.05 origin/release-24.05
cd .worktree/backport-334701-to-release-24.05
git switch --create backport-334701-to-release-24.05
git cherry-pick -x ff5ec3eb342cdc43be2a6bff5bf414b0e8c88861 d6898a6bda9fa2eceac47d1b6ce3e9dfa209e96b
```
