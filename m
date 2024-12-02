From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages: add homepage
Date: Mon, 02 Dec 2024 19:53:27 +0000
Message-ID: <321744.c2512634305@nixpkgs.nixlore.dev>
In-Reply-To: <321744@nixpkgs.nixlore.dev>
References: <321744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321744#issuecomment-2512634305
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321744-to-release-24.05 origin/release-24.05
cd .worktree/backport-321744-to-release-24.05
git switch --create backport-321744-to-release-24.05
git cherry-pick -x 63a869db05cac36de1010b8f165afa2d407e1d2f
```
