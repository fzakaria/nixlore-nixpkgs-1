From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: 1.12.0 -> 1.12.1
Date: Fri, 27 Jun 2025 11:56:11 +0000
Message-ID: <420187.c3012758984@nixpkgs.nixlore.dev>
In-Reply-To: <420187@nixpkgs.nixlore.dev>
References: <420187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420187#issuecomment-3012758984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420187-to-release-25.05 origin/release-25.05
cd .worktree/backport-420187-to-release-25.05
git switch --create backport-420187-to-release-25.05
git cherry-pick -x 8eba83d9fb43fa9ea1a3a9779fac807e57c3f854
```
