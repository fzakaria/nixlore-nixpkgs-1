From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 22:11:35 +0000
Message-ID: <272744.c1847906477@nixpkgs.nixlore.dev>
In-Reply-To: <272744@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#issuecomment-1847906477
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272744-to-release-23.11 origin/release-23.11
cd .worktree/backport-272744-to-release-23.11
git switch --create backport-272744-to-release-23.11
git cherry-pick -x 67cc78643d7307b7a4cd783e43c53346fdea18bf 016993237f083abba26f436eb201ac35ecc3ebd3 7438f4e0de4f41a562c4292a035f406129208bfd 50793752a71b35bc0dab203db7d6ad18281e2e1e
```
