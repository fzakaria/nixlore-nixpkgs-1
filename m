From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-sarif: 0.7.0 -> 0.8.0
Date: Thu, 15 May 2025 01:24:32 +0000
Message-ID: <405484.c2881955071@nixpkgs.nixlore.dev>
In-Reply-To: <405484@nixpkgs.nixlore.dev>
References: <405484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405484#issuecomment-2881955071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-405484-to-release-24.11 origin/release-24.11
cd .worktree/backport-405484-to-release-24.11
git switch --create backport-405484-to-release-24.11
git cherry-pick -x 36c4d8977c9114274991cd9d1df3df8c07ff2219
```
