From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Fri, 06 Jun 2025 19:02:38 +0000
Message-ID: <400194.c2950266621@nixpkgs.nixlore.dev>
In-Reply-To: <400194@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#issuecomment-2950266621
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-400194-to-release-25.05 origin/release-25.05
cd .worktree/backport-400194-to-release-25.05
git switch --create backport-400194-to-release-25.05
git cherry-pick -x 4b153aad5d363b9d88ca4b47b4628f8032d05863 d6413ba43682273de9595d4193f64209ff8d770e
```
