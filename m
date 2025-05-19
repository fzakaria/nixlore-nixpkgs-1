From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: rework highlights section
Date: Mon, 19 May 2025 06:37:05 +0000
Message-ID: <408325.c2889790742@nixpkgs.nixlore.dev>
In-Reply-To: <408325@nixpkgs.nixlore.dev>
References: <408325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408325#issuecomment-2889790742
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-408325-to-release-24.11 origin/release-24.11
cd .worktree/backport-408325-to-release-24.11
git switch --create backport-408325-to-release-24.11
git cherry-pick -x 8ae93090316c25d180d8d3399dde5ab551522a5e
```
