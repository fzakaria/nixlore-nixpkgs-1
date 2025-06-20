From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.11.13 -> 1.11.14
Date: Fri, 20 Jun 2025 04:52:45 +0000
Message-ID: <418129.c2989790398@nixpkgs.nixlore.dev>
In-Reply-To: <418129@nixpkgs.nixlore.dev>
References: <418129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418129#issuecomment-2989790398
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418129-to-release-25.05 origin/release-25.05
cd .worktree/backport-418129-to-release-25.05
git switch --create backport-418129-to-release-25.05
git cherry-pick -x e5e29a0108882f38fc81602b4f054147fe155a74
```
