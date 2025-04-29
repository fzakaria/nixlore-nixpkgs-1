From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Tue, 29 Apr 2025 21:13:37 +0000
Message-ID: <389779.c2840261580@nixpkgs.nixlore.dev>
In-Reply-To: <389779@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#issuecomment-2840261580
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389779-to-release-24.11 origin/release-24.11
cd .worktree/backport-389779-to-release-24.11
git switch --create backport-389779-to-release-24.11
git cherry-pick -x f962ffb61629116d98a58d17e3e7d9dee1532cae 62eb900676cdcaaeb0068c34a5abd4c4d6449d1c
```
