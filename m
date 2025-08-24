From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermostLatest: 10.9.2 -> 10.10.1
Date: Sun, 24 Aug 2025 06:35:48 +0000
Message-ID: <422855.c3217877491@nixpkgs.nixlore.dev>
In-Reply-To: <422855@nixpkgs.nixlore.dev>
References: <422855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422855#issuecomment-3217877491
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422855-to-release-25.05 origin/release-25.05
cd .worktree/backport-422855-to-release-25.05
git switch --create backport-422855-to-release-25.05
git cherry-pick -x ada9b83c4da43a792f68505de05e928eb774b733
```
