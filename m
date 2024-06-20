From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Thu, 20 Jun 2024 11:29:30 +0000
Message-ID: <319865.c2180448180@nixpkgs.nixlore.dev>
In-Reply-To: <319865@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#issuecomment-2180448180
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-319865-to-release-24.05 origin/release-24.05
cd .worktree/backport-319865-to-release-24.05
git switch --create backport-319865-to-release-24.05
git cherry-pick -x 6a0b6a6b74a71be7c37b9d8bc4472cf087aff709 4f0fbbd09a0fbe12f0143d7f5a1823d72bb0aab6 c508cc5bedbf8e5455670c19362aba8c41ff70c1
```
