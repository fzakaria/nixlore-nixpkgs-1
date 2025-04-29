From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: 0.30.1 -> 0.33.0
Date: Tue, 29 Apr 2025 08:50:43 +0000
Message-ID: <402570.c2837983473@nixpkgs.nixlore.dev>
In-Reply-To: <402570@nixpkgs.nixlore.dev>
References: <402570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402570#issuecomment-2837983473
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-402570-to-release-24.11 origin/release-24.11
cd .worktree/backport-402570-to-release-24.11
git switch --create backport-402570-to-release-24.11
git cherry-pick -x 956f94252a7fff048583c109e3fd4b7885f8fa9f
```
