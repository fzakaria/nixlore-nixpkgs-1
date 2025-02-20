From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] adminerneo: 4.13 -> 4.14; rename from adminer-pematon
Date: Thu, 20 Feb 2025 10:56:29 +0000
Message-ID: <383598.c2671150789@nixpkgs.nixlore.dev>
In-Reply-To: <383598@nixpkgs.nixlore.dev>
References: <383598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383598#issuecomment-2671150789
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383598-to-release-24.11 origin/release-24.11
cd .worktree/backport-383598-to-release-24.11
git switch --create backport-383598-to-release-24.11
git cherry-pick -x e7479fa7e5b214c0510fd6260442b7c2bad28d54 c0dd3a9f5892deab3892a3c9be93630bdfa63317 36b71eb508cd430222b68b00386e3ba999f2fc4b
```
