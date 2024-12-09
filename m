From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uncrustify: 0.80.0 -> 0.80.1
Date: Mon, 09 Dec 2024 18:24:14 +0000
Message-ID: <363482.c2529015097@nixpkgs.nixlore.dev>
In-Reply-To: <363482@nixpkgs.nixlore.dev>
References: <363482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363482#issuecomment-2529015097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363482-to-release-24.11 origin/release-24.11
cd .worktree/backport-363482-to-release-24.11
git switch --create backport-363482-to-release-24.11
git cherry-pick -x 80e73f44faf35bca5aabbbeefa2bcfbdb19b6cae
```
