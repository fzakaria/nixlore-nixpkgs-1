From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: 2.13.2 -> 2.13.3
Date: Thu, 19 Sep 2024 03:57:19 +0000
Message-ID: <329736.c2359924865@nixpkgs.nixlore.dev>
In-Reply-To: <329736@nixpkgs.nixlore.dev>
References: <329736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329736#issuecomment-2359924865
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-329736-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-329736-to-staging-24.05
git switch --create backport-329736-to-staging-24.05
git cherry-pick -x 8e14f63b37be18a0e7b7a533235de31b933bc0c8
```
