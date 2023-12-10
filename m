From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-automation: fix lovelace card entrypoint
Date: Sun, 10 Dec 2023 13:38:34 +0000
Message-ID: <272403.c1848968349@nixpkgs.nixlore.dev>
In-Reply-To: <272403@nixpkgs.nixlore.dev>
References: <272403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272403#issuecomment-1848968349
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-272403-to-release-23.11 origin/release-23.11
cd .worktree/backport-272403-to-release-23.11
git switch --create backport-272403-to-release-23.11
git cherry-pick -x d809a6f9c30d6d7dd0a87025553c28067810edf0 76671902e03c55f6bdf22a74d44818202293bb39
```
