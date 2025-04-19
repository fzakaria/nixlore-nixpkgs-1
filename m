From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msbuild-structured-log-viewer: migrate lockfile to JSON
Date: Sat, 19 Apr 2025 16:16:16 +0000
Message-ID: <367542.c2816769070@nixpkgs.nixlore.dev>
In-Reply-To: <367542@nixpkgs.nixlore.dev>
References: <367542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367542#issuecomment-2816769070
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367542-to-release-24.11 origin/release-24.11
cd .worktree/backport-367542-to-release-24.11
git switch --create backport-367542-to-release-24.11
git cherry-pick -x 7c4f892159065be5f06a7468f217650ecfaa7c7d
```
