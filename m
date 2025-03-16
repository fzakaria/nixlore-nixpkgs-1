From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bign-handheld-thumbnailer: 1.1.1 -> 1.1.2
Date: Sun, 16 Mar 2025 13:54:31 +0000
Message-ID: <378024.c2727453445@nixpkgs.nixlore.dev>
In-Reply-To: <378024@nixpkgs.nixlore.dev>
References: <378024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378024#issuecomment-2727453445
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378024-to-release-24.11 origin/release-24.11
cd .worktree/backport-378024-to-release-24.11
git switch --create backport-378024-to-release-24.11
git cherry-pick -x cf2ffff09a1e644e13a1a1c8b4d068bfddbcc3ee
```
