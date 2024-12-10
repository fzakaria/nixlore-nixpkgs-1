From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-tools: 1.221.0 -> 1.221.2
Date: Tue, 10 Dec 2024 11:01:18 +0000
Message-ID: <363406.c2531244872@nixpkgs.nixlore.dev>
In-Reply-To: <363406@nixpkgs.nixlore.dev>
References: <363406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363406#issuecomment-2531244872
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-363406-to-release-24.11 origin/release-24.11
cd .worktree/backport-363406-to-release-24.11
git switch --create backport-363406-to-release-24.11
git cherry-pick -x 91cdcf7e36091dca63f6fabc59afa6e79de332a5
```
