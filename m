From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client: B7-rc1 -> B7
Date: Wed, 19 Mar 2025 23:16:47 +0000
Message-ID: <387491.c2738490710@nixpkgs.nixlore.dev>
In-Reply-To: <387491@nixpkgs.nixlore.dev>
References: <387491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387491#issuecomment-2738490710
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-387491-to-release-24.11 origin/release-24.11
cd .worktree/backport-387491-to-release-24.11
git switch --create backport-387491-to-release-24.11
git cherry-pick -x 9b8b1ba8c4083fb6cfe51d36e75e14a276a47b45 2dc4a43904bdbb5e19ad1d11381f8502fb5e323e
```
