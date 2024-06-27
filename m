From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Apply unreleased patch to fix pkexec without a graphical agent
Date: Thu, 27 Jun 2024 18:44:50 +0000
Message-ID: <322207.c2195449739@nixpkgs.nixlore.dev>
In-Reply-To: <322207@nixpkgs.nixlore.dev>
References: <322207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322207#issuecomment-2195449739
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-322207-to-release-24.05 origin/release-24.05
cd .worktree/backport-322207-to-release-24.05
git switch --create backport-322207-to-release-24.05
git cherry-pick -x 26b7b2fe4d95856c1d44751f0035292b5d98362c
```
