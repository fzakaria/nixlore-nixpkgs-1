From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-authentication-service: 0.13.0 -> 0.14.1
Date: Sun, 09 Mar 2025 10:13:35 +0000
Message-ID: <386314.c2708779339@nixpkgs.nixlore.dev>
In-Reply-To: <386314@nixpkgs.nixlore.dev>
References: <386314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386314#issuecomment-2708779339
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-386314-to-release-24.11 origin/release-24.11
cd .worktree/backport-386314-to-release-24.11
git switch --create backport-386314-to-release-24.11
git cherry-pick -x dd818178b7609a5308aa619e5c9054ed0d245e2e f6b7361fc0350b133f3a7795305c35645545ab1e
```
