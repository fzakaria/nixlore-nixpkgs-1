From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/make-tarball.nix: avoid hardlinks
Date: Tue, 04 Jun 2024 13:15:02 +0000
Message-ID: <317122.c2147509708@nixpkgs.nixlore.dev>
In-Reply-To: <317122@nixpkgs.nixlore.dev>
References: <317122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317122#issuecomment-2147509708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-317122-to-release-23.11 origin/release-23.11
cd .worktree/backport-317122-to-release-23.11
git switch --create backport-317122-to-release-23.11
git cherry-pick -x 72e89d74616d06080f897e2fb237c4845c264bf4
```
