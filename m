From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: 1.0.0 -> 1.0.1
Date: Sun, 22 Sep 2024 18:28:20 +0000
Message-ID: <343744.c2366905679@nixpkgs.nixlore.dev>
In-Reply-To: <343744@nixpkgs.nixlore.dev>
References: <343744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343744#issuecomment-2366905679
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-343744-to-release-24.05 origin/release-24.05
cd .worktree/backport-343744-to-release-24.05
git switch --create backport-343744-to-release-24.05
git cherry-pick -x 061d9eb2d936b76e8ff680e194445fcee9ac7778 a0b89aac042c3da21b9727d662fac3556890e48f
```
