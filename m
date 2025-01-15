From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sops: 3.9.2 -> 3.9.3
Date: Wed, 15 Jan 2025 09:54:58 +0000
Message-ID: <369793.c2592171388@nixpkgs.nixlore.dev>
In-Reply-To: <369793@nixpkgs.nixlore.dev>
References: <369793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369793#issuecomment-2592171388
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-369793-to-release-24.11 origin/release-24.11
cd .worktree/backport-369793-to-release-24.11
git switch --create backport-369793-to-release-24.11
git cherry-pick -x d9d8c9feb9fc6617d4be0ade4fc5ea2570206bb8
```
