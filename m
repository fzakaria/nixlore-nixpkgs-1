From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wechat-uos: 4.0.1.7 -> 4.0.1.12
Date: Tue, 04 Mar 2025 05:58:07 +0000
Message-ID: <383852.c2696305861@nixpkgs.nixlore.dev>
In-Reply-To: <383852@nixpkgs.nixlore.dev>
References: <383852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383852#issuecomment-2696305861
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383852-to-release-24.11 origin/release-24.11
cd .worktree/backport-383852-to-release-24.11
git switch --create backport-383852-to-release-24.11
git cherry-pick -x e4a72293ae627c0ebc6f03a6427632114001d35d e12bc01f0a3756c2e0b21d018d0df31ac1b614a2
```
