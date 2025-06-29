From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.pixelfed.standard: handleTestOn -> runTestOn
Date: Sun, 29 Jun 2025 01:13:24 +0000
Message-ID: <420281.c3016201232@nixpkgs.nixlore.dev>
In-Reply-To: <420281@nixpkgs.nixlore.dev>
References: <420281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420281#issuecomment-3016201232
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-420281-to-release-25.05 origin/release-25.05
cd .worktree/backport-420281-to-release-25.05
git switch --create backport-420281-to-release-25.05
git cherry-pick -x 0c50bbe465a252251568577e4c0e4073ec57858a
```
