From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_28: 2.28.1 -> 2.28.2
Date: Wed, 23 Apr 2025 06:35:29 +0000
Message-ID: <400262.c2823215078@nixpkgs.nixlore.dev>
In-Reply-To: <400262@nixpkgs.nixlore.dev>
References: <400262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400262#issuecomment-2823215078
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-400262-to-release-24.11 origin/release-24.11
cd .worktree/backport-400262-to-release-24.11
git switch --create backport-400262-to-release-24.11
git cherry-pick -x 756dda5cd13a59177ed8dfca8a0b4f5db12b1da1 e5b760b14f736e3f26fd351b619dd775ec963515
```
