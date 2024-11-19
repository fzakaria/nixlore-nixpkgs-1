From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: add patch to fix .pc file
Date: Tue, 19 Nov 2024 15:40:43 +0000
Message-ID: <357284.c2486064711@nixpkgs.nixlore.dev>
In-Reply-To: <357284@nixpkgs.nixlore.dev>
References: <357284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357284#issuecomment-2486064711
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-357284-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-357284-to-staging-24.11
git switch --create backport-357284-to-staging-24.11
git cherry-pick -x 505530e3de15f4b3599416b15cb08a12fe7671ae 36a7b78f7c30b1ef522bcb4899092d57c967055e
```
