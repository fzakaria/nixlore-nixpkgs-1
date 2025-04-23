From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: 1.8.0 -> 1.8.2
Date: Wed, 23 Apr 2025 11:02:59 +0000
Message-ID: <400426.c2823913919@nixpkgs.nixlore.dev>
In-Reply-To: <400426@nixpkgs.nixlore.dev>
References: <400426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400426#issuecomment-2823913919
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400426-to-release-24.11 origin/release-24.11
cd .worktree/backport-400426-to-release-24.11
git switch --create backport-400426-to-release-24.11
git cherry-pick -x d7afeaea8ae76ffadf5da4e587454d238a1cd8a6
```
