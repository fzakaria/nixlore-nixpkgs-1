From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: do not include udev on Mac
Date: Tue, 21 Jan 2025 12:48:35 +0000
Message-ID: <374559.c2604645196@nixpkgs.nixlore.dev>
In-Reply-To: <374559@nixpkgs.nixlore.dev>
References: <374559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374559#issuecomment-2604645196
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374559-to-release-24.11 origin/release-24.11
cd .worktree/backport-374559-to-release-24.11
git switch --create backport-374559-to-release-24.11
git cherry-pick -x 83972e4ab98a6e66c65fa904b16ca702a58390e7
```
