From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php83: 8.3.19 -> 8.3.20
Date: Mon, 14 Apr 2025 08:31:38 +0000
Message-ID: <398104.c2800874662@nixpkgs.nixlore.dev>
In-Reply-To: <398104@nixpkgs.nixlore.dev>
References: <398104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398104#issuecomment-2800874662
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-398104-to-release-24.11 origin/release-24.11
cd .worktree/backport-398104-to-release-24.11
git switch --create backport-398104-to-release-24.11
git cherry-pick -x 6572a9c92693d5d795970d1995cd907e97e9b8bc
```
