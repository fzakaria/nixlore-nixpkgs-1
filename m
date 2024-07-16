From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 2.5.11 -> 2.5.15, ruby.rubygems: 3.5.11 -> 3.5.15
Date: Tue, 16 Jul 2024 11:27:29 +0000
Message-ID: <321040.c2230657966@nixpkgs.nixlore.dev>
In-Reply-To: <321040@nixpkgs.nixlore.dev>
References: <321040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321040#issuecomment-2230657966
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-321040-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-321040-to-staging-24.05
git switch --create backport-321040-to-staging-24.05
git cherry-pick -x af6690a77161745a59d5c94719113d9b3ddf9505 edb4e41b4b0d5f2e36e53718ed00bc86c517d8e0 a1d6c177ecbaa6464cc515aae2a848fb405fe93f
```
