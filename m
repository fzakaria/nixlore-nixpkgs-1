From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: option to set the service name of a oci-ontainer
Date: Sat, 04 Jan 2025 14:40:11 +0000
Message-ID: <370089.c2571322386@nixpkgs.nixlore.dev>
In-Reply-To: <370089@nixpkgs.nixlore.dev>
References: <370089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370089#issuecomment-2571322386
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370089-to-release-24.11 origin/release-24.11
cd .worktree/backport-370089-to-release-24.11
git switch --create backport-370089-to-release-24.11
git cherry-pick -x d01038921c03a0237a1a23cb4b7ad94ca94036a5
```
