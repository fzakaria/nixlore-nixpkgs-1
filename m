From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: set meta.mainProgram
Date: Sun, 29 Dec 2024 21:23:53 +0000
Message-ID: <358022.c2564842022@nixpkgs.nixlore.dev>
In-Reply-To: <358022@nixpkgs.nixlore.dev>
References: <358022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358022#issuecomment-2564842022
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-358022-to-release-24.11 origin/release-24.11
cd .worktree/backport-358022-to-release-24.11
git switch --create backport-358022-to-release-24.11
git cherry-pick -x 17a8a6b7e475d78c3eea4f9112759a8649088a08 4d2a2ff20dd9c9ac96694261a87ed44fb11a50ea
```
