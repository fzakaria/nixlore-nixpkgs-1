From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_25: 2.25.3 -> 2.25.4
Date: Sun, 19 Jan 2025 08:04:37 +0000
Message-ID: <374964.c2600748684@nixpkgs.nixlore.dev>
In-Reply-To: <374964@nixpkgs.nixlore.dev>
References: <374964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374964#issuecomment-2600748684
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-374964-to-release-24.11 origin/release-24.11
cd .worktree/backport-374964-to-release-24.11
git switch --create backport-374964-to-release-24.11
git cherry-pick -x 7ba58561e903e07b1c196cee19bd0a28f486993b
```
