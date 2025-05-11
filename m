From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{manual-nixos,nix-parse}: fix failing workflows
Date: Sun, 11 May 2025 10:42:19 +0000
Message-ID: <406138.c2869680808@nixpkgs.nixlore.dev>
In-Reply-To: <406138@nixpkgs.nixlore.dev>
References: <406138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406138#issuecomment-2869680808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-406138-to-release-24.11 origin/release-24.11
cd .worktree/backport-406138-to-release-24.11
git switch --create backport-406138-to-release-24.11
git cherry-pick -x 3605e434726dbf478b63b3a4c410c76cdd489580 b431c55e32b4b782f4b39dc7ccd15df84ed7ae81
```
