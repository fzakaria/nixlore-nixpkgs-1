From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] privatebin: 1.7.5 -> 1.7.6 and refactor
Date: Sun, 02 Feb 2025 17:29:34 +0000
Message-ID: <378559.c2629482258@nixpkgs.nixlore.dev>
In-Reply-To: <378559@nixpkgs.nixlore.dev>
References: <378559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378559#issuecomment-2629482258
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-378559-to-release-24.11 origin/release-24.11
cd .worktree/backport-378559-to-release-24.11
git switch --create backport-378559-to-release-24.11
git cherry-pick -x 277e7814853e3ad5020d0f5f8323c83c4216fffa eaebf07e03290d6a25ce30cf1ac541d451139b4a
```
