From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gale: fix build, 1.1.4 -> 1.2.2
Date: Sun, 19 Jan 2025 12:31:20 +0000
Message-ID: <370405.c2600840228@nixpkgs.nixlore.dev>
In-Reply-To: <370405@nixpkgs.nixlore.dev>
References: <370405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370405#issuecomment-2600840228
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370405-to-release-24.11 origin/release-24.11
cd .worktree/backport-370405-to-release-24.11
git switch --create backport-370405-to-release-24.11
git cherry-pick -x ab37e6df31abfa69284d5fc55b1437c40eb8b1d3 79b3a27e4245abb66b7cb4dab1a76ca2a24cde82
```
