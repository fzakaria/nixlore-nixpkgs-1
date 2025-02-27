From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 10.4.1 -> 10.5.2
Date: Thu, 27 Feb 2025 09:02:53 +0000
Message-ID: <385175.c2687318830@nixpkgs.nixlore.dev>
In-Reply-To: <385175@nixpkgs.nixlore.dev>
References: <385175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385175#issuecomment-2687318830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-385175-to-release-24.11 origin/release-24.11
cd .worktree/backport-385175-to-release-24.11
git switch --create backport-385175-to-release-24.11
git cherry-pick -x fc4cf06502a8d4582c4d0ed98db36ab69f298bde
```
