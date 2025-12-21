From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.streaming-form-data: 1.13.0 -> 1.19.1
Date: Sun, 21 Dec 2025 20:54:47 +0000
Message-ID: <415656.c3679464263@nixpkgs.nixlore.dev>
In-Reply-To: <415656@nixpkgs.nixlore.dev>
References: <415656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415656#issuecomment-3679464263
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415656-to-release-25.05 origin/release-25.05
cd .worktree/backport-415656-to-release-25.05
git switch --create backport-415656-to-release-25.05
git cherry-pick -x ef8462dbca40bc497df0712265a2588bef5a8c93 5fb2e04299686399b555cc2492266481a18ad260
```
