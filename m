From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lock: 1.3.7 -> 1.3.8
Date: Mon, 13 Jan 2025 16:18:44 +0000
Message-ID: <373309.c2587570222@nixpkgs.nixlore.dev>
In-Reply-To: <373309@nixpkgs.nixlore.dev>
References: <373309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373309#issuecomment-2587570222
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373309-to-release-24.11 origin/release-24.11
cd .worktree/backport-373309-to-release-24.11
git switch --create backport-373309-to-release-24.11
git cherry-pick -x 0b1de3e54074708b241448313eddbda0e60ffed0
```
