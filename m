From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible: 2.1.4 -> 2.1.5
Date: Wed, 05 Mar 2025 10:21:26 +0000
Message-ID: <382345.c2700485293@nixpkgs.nixlore.dev>
In-Reply-To: <382345@nixpkgs.nixlore.dev>
References: <382345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382345#issuecomment-2700485293
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382345-to-release-24.11 origin/release-24.11
cd .worktree/backport-382345-to-release-24.11
git switch --create backport-382345-to-release-24.11
git cherry-pick -x 9ce2c657ebb75ac888c69204d68ad648affbb33f 106f5e5f86bdc17875fddbfa37939f948ba24832
```
