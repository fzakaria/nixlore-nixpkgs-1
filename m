From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch,cwtch-ui: Update to latest versions 0.1.5 and 1.15.4
Date: Sun, 09 Feb 2025 15:18:11 +0000
Message-ID: <365434.c2646353025@nixpkgs.nixlore.dev>
In-Reply-To: <365434@nixpkgs.nixlore.dev>
References: <365434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365434#issuecomment-2646353025
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-365434-to-release-24.11 origin/release-24.11
cd .worktree/backport-365434-to-release-24.11
git switch --create backport-365434-to-release-24.11
git cherry-pick -x 2cf1cfd34d9b5db8c477c84a608354606f31fad9 3b1b987285acaba03f6d13a23b79fcf2e49f02f6
```
