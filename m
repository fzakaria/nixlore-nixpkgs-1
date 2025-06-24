From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrencode: adopt, cleanup
Date: Tue, 24 Jun 2025 02:49:37 +0000
Message-ID: <418487.c2998597661@nixpkgs.nixlore.dev>
In-Reply-To: <418487@nixpkgs.nixlore.dev>
References: <418487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418487#issuecomment-2998597661
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-418487-to-release-25.05 origin/release-25.05
cd .worktree/backport-418487-to-release-25.05
git switch --create backport-418487-to-release-25.05
git cherry-pick -x 9d644e7eedb4abfb24b34185f9c27bfd1a99fb6f
```
