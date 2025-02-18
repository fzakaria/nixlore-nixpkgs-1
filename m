From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.30.1 -> 3.32.2
Date: Tue, 18 Feb 2025 20:20:51 +0000
Message-ID: <382946.c2666851822@nixpkgs.nixlore.dev>
In-Reply-To: <382946@nixpkgs.nixlore.dev>
References: <382946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382946#issuecomment-2666851822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-382946-to-release-24.11 origin/release-24.11
cd .worktree/backport-382946-to-release-24.11
git switch --create backport-382946-to-release-24.11
git cherry-pick -x 90a3babd36ef56d1d63ebc624c2040c348d87b46
```
