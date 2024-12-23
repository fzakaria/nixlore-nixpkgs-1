From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 7.35.0 -> 7.36.0; signal-desktop(darwin): 7.35.0 -> 7.36.0; signal-desktop(aarch64-linux): 7.34.0 -> 7.36.0
Date: Mon, 23 Dec 2024 17:01:05 +0000
Message-ID: <364691.c2560033084@nixpkgs.nixlore.dev>
In-Reply-To: <364691@nixpkgs.nixlore.dev>
References: <364691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364691#issuecomment-2560033084
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-364691-to-release-24.05 origin/release-24.05
cd .worktree/backport-364691-to-release-24.05
git switch --create backport-364691-to-release-24.05
git cherry-pick -x 60bd0eab7cd050bbfe0c91f24ccef8a93b110a7c 25fc067aff095e97d1edf0a1c37f4c38226a1fbb 4c24a07cafd18333dbf1d7fa97e60b37e1ec0829
```
