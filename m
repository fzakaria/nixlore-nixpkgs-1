From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: 1.6.1 -> 1.7.0
Date: Wed, 11 Dec 2024 12:15:21 +0000
Message-ID: <356901.c2535830473@nixpkgs.nixlore.dev>
In-Reply-To: <356901@nixpkgs.nixlore.dev>
References: <356901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356901#issuecomment-2535830473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-356901-to-release-24.11 origin/release-24.11
cd .worktree/backport-356901-to-release-24.11
git switch --create backport-356901-to-release-24.11
git cherry-pick -x a113a85dfa69bf0b15b32e17ba4fbae91b3e8c52
```
