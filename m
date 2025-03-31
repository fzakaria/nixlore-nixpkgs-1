From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-devedition-unwrapped: 137.0b6 -> 137.0b8
Date: Mon, 31 Mar 2025 12:26:47 +0000
Message-ID: <391439.c2766071465@nixpkgs.nixlore.dev>
In-Reply-To: <391439@nixpkgs.nixlore.dev>
References: <391439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391439#issuecomment-2766071465
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-391439-to-release-24.11 origin/release-24.11
cd .worktree/backport-391439-to-release-24.11
git switch --create backport-391439-to-release-24.11
git cherry-pick -x b4ca269cac6268b26775a64ca1ac1f51a752ca6a
```
