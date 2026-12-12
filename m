From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2026.11.1 -> 2026.11.2
Date: Sat, 12 Dec 2026 18:21:10 +0000
Message-ID: <600936.c7657319097@nixpkgs.nixlore.dev>
In-Reply-To: <600936@nixpkgs.nixlore.dev>
References: <600936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600936#issuecomment-7657319097
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-600936-to-release-26.11 origin/release-26.11
cd .worktree/backport-600936-to-release-26.11
git switch --create backport-600936-to-release-26.11
git cherry-pick -x 9a8e7cf665d19940cec1c7d442b52b0debecaab9
```
