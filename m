From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for my maintainer status
Date: Thu, 22 Feb 2024 19:34:53 +0000
Message-ID: <290655.c1960121062@nixpkgs.nixlore.dev>
In-Reply-To: <290655@nixpkgs.nixlore.dev>
References: <290655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290655#issuecomment-1960121062
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-290655-to-release-23.11 origin/release-23.11
cd .worktree/backport-290655-to-release-23.11
git switch --create backport-290655-to-release-23.11
git cherry-pick -x 8d222b4cdca1cd1116612e0d291c4884470f4d8a 0eac6bf6793576c01cdd3f4156585e9c4a06674d d216170770635164e272ff8991be428e17e0a606
```
