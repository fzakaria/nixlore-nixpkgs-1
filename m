From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microsoft-edge: 137.0.3296.83 -> 137.0.3296.93
Date: Mon, 23 Jun 2025 19:07:29 +0000
Message-ID: <419268.c2997652134@nixpkgs.nixlore.dev>
In-Reply-To: <419268@nixpkgs.nixlore.dev>
References: <419268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419268#issuecomment-2997652134
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419268-to-release-25.05 origin/release-25.05
cd .worktree/backport-419268-to-release-25.05
git switch --create backport-419268-to-release-25.05
git cherry-pick -x 75d0c240aca1d3634c941fe42ac9a2ebae3cbd3c
```
