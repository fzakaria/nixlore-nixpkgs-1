From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.21.1 -> 0.21.2
Date: Fri, 26 Jul 2024 18:23:24 +0000
Message-ID: <330099.c2253261234@nixpkgs.nixlore.dev>
In-Reply-To: <330099@nixpkgs.nixlore.dev>
References: <330099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330099#issuecomment-2253261234
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-330099-to-release-24.05 origin/release-24.05
cd .worktree/backport-330099-to-release-24.05
git switch --create backport-330099-to-release-24.05
git cherry-pick -x 8f509ee7483fb84985e5e26f2286650ca372872e
```
