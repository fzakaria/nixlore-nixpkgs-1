From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oelint-adv: 4.4.0 -> 4.4.1
Date: Thu, 29 Feb 2024 01:08:10 +0000
Message-ID: <292005.c1970196964@nixpkgs.nixlore.dev>
In-Reply-To: <292005@nixpkgs.nixlore.dev>
References: <292005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292005#issuecomment-1970196964
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292005-to-release-23.11 origin/release-23.11
cd .worktree/backport-292005-to-release-23.11
git switch --create backport-292005-to-release-23.11
git cherry-pick -x 77b008a874cf25974c34339a518b1ededc6506b0
```
