From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.14.0-1.25060.2 -> 4.14.0-1.25074.7
Date: Mon, 10 Feb 2025 12:17:58 +0000
Message-ID: <379787.c2647821962@nixpkgs.nixlore.dev>
In-Reply-To: <379787@nixpkgs.nixlore.dev>
References: <379787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379787#issuecomment-2647821962
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-379787-to-release-24.11 origin/release-24.11
cd .worktree/backport-379787-to-release-24.11
git switch --create backport-379787-to-release-24.11
git cherry-pick -x 1cd039866ff4728d85430ba66af60ba790a4789b
```
