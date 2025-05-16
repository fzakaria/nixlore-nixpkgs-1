From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 25.02.4 -> 25.02.5
Date: Fri, 16 May 2025 03:28:04 +0000
Message-ID: <407390.c2885538423@nixpkgs.nixlore.dev>
In-Reply-To: <407390@nixpkgs.nixlore.dev>
References: <407390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407390#issuecomment-2885538423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-407390-to-release-24.11 origin/release-24.11
cd .worktree/backport-407390-to-release-24.11
git switch --create backport-407390-to-release-24.11
git cherry-pick -x 1bc6c0900fe4b28a4ce0ffa81f978e0e3fb7bdc9
```
