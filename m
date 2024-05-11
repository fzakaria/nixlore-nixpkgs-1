From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pixiecore: fix apiServer example
Date: Sat, 11 May 2024 21:02:06 +0000
Message-ID: <310362.c2106030636@nixpkgs.nixlore.dev>
In-Reply-To: <310362@nixpkgs.nixlore.dev>
References: <310362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310362#issuecomment-2106030636
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310362-to-release-23.11 origin/release-23.11
cd .worktree/backport-310362-to-release-23.11
git switch --create backport-310362-to-release-23.11
git cherry-pick -x 2390ec6b9ee5cd15e4df9a489ec3fbb193d42331
```
