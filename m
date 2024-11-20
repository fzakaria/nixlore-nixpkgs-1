From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: 1.25.4.4818 -> 1.26.1.4844
Date: Wed, 20 Nov 2024 09:51:04 +0000
Message-ID: <357362.c2488107085@nixpkgs.nixlore.dev>
In-Reply-To: <357362@nixpkgs.nixlore.dev>
References: <357362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357362#issuecomment-2488107085
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-357362-to-release-24.05 origin/release-24.05
cd .worktree/backport-357362-to-release-24.05
git switch --create backport-357362-to-release-24.05
git cherry-pick -x e65ba64c2920d4cc69b5af1cbfa211149948e711
```
