From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.91.0 -> 1.91.2
Date: Sun, 16 Feb 2025 20:53:21 +0000
Message-ID: <382593.c2661613322@nixpkgs.nixlore.dev>
In-Reply-To: <382593@nixpkgs.nixlore.dev>
References: <382593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382593#issuecomment-2661613322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382593-to-release-24.11 origin/release-24.11
cd .worktree/backport-382593-to-release-24.11
git switch --create backport-382593-to-release-24.11
git cherry-pick -x 65645c89ef273341edebb6f5b749f4a8b71d7283
```
