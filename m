From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.87.0 -> 1.88.0
Date: Thu, 31 Jul 2025 11:03:03 +0000
Message-ID: <420390.c3139486633@nixpkgs.nixlore.dev>
In-Reply-To: <420390@nixpkgs.nixlore.dev>
References: <420390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420390#issuecomment-3139486633
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420390-to-release-25.05 origin/release-25.05
cd .worktree/backport-420390-to-release-25.05
git switch --create backport-420390-to-release-25.05
git cherry-pick -x 3dc866c475dd680885594c9c773933072e849eab
```
