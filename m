From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: fix random errors
Date: Mon, 02 Jun 2025 20:07:51 +0000
Message-ID: <413239.c2932298373@nixpkgs.nixlore.dev>
In-Reply-To: <413239@nixpkgs.nixlore.dev>
References: <413239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413239#issuecomment-2932298373
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-413239-to-release-25.05 origin/release-25.05
cd .worktree/backport-413239-to-release-25.05
git switch --create backport-413239-to-release-25.05
git cherry-pick -x 3dd14d8a5176e7a790e6eeeab7bfebd49c4b8eab
```
