From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-file: init at 1.0.0
Date: Wed, 06 Dec 2023 14:35:44 +0000
Message-ID: <262046.c1843010558@nixpkgs.nixlore.dev>
In-Reply-To: <262046@nixpkgs.nixlore.dev>
References: <262046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262046#issuecomment-1843010558
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-262046-to-release-23.11 origin/release-23.11
cd .worktree/backport-262046-to-release-23.11
git switch --create backport-262046-to-release-23.11
git cherry-pick -x 942620ba9e1cea9513413b70b8af802c216dbaa2 86498a74a769ab07f865f02c641e80fc47e7458b
```
