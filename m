From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_2021_11_0: address feedback from #405670
Date: Tue, 13 May 2025 23:31:29 +0000
Message-ID: <406814.c2878178595@nixpkgs.nixlore.dev>
In-Reply-To: <406814@nixpkgs.nixlore.dev>
References: <406814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406814#issuecomment-2878178595
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406814-to-release-24.11 origin/release-24.11
cd .worktree/backport-406814-to-release-24.11
git switch --create backport-406814-to-release-24.11
git cherry-pick -x 4ef79e9e3f3320ca6d3bec474c9f5d853bb2def6
```
