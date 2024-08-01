From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-chrome: 127.0.6533.72 -> 127.0.6533.88
Date: Thu, 01 Aug 2024 03:13:34 +0000
Message-ID: <331348.c2261878145@nixpkgs.nixlore.dev>
In-Reply-To: <331348@nixpkgs.nixlore.dev>
References: <331348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331348#issuecomment-2261878145
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331348-to-release-24.05 origin/release-24.05
cd .worktree/backport-331348-to-release-24.05
git switch --create backport-331348-to-release-24.05
git cherry-pick -x b9d830f4200dfd913bc46c69a04ab2bffd5c18c7 9eb80226b47bf906eab3e41a1bd3ddc53c17865c fb0dede5f67da9d153221f30a09078a2a07ddb4c 3df37db21c9bb71cb30a16b77ac834f2c2931911
```
