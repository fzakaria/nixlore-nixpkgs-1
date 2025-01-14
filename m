From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envision: add libnotify dependency to wivrn
Date: Tue, 14 Jan 2025 08:31:20 +0000
Message-ID: <372276.c2589304769@nixpkgs.nixlore.dev>
In-Reply-To: <372276@nixpkgs.nixlore.dev>
References: <372276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372276#issuecomment-2589304769
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-372276-to-release-24.11 origin/release-24.11
cd .worktree/backport-372276-to-release-24.11
git switch --create backport-372276-to-release-24.11
git cherry-pick -x 0e5f06c6af75f464d924c31126059d9081787355
```
