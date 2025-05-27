From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 138.0.4 -> 139.0; 128.10.1.esr -> 128.11.0esr
Date: Tue, 27 May 2025 07:20:38 +0000
Message-ID: <411228.c2911437928@nixpkgs.nixlore.dev>
In-Reply-To: <411228@nixpkgs.nixlore.dev>
References: <411228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411228#issuecomment-2911437928
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411228-to-release-24.11 origin/release-24.11
cd .worktree/backport-411228-to-release-24.11
git switch --create backport-411228-to-release-24.11
git cherry-pick -x 83d02af8b35fd69b8bc795a6aea942b1c8ce7015 a91995a5a1f3da13d638a2a3454a6c79f90b5a14 cc31b635a99fed0baf717b4e32a58c019af9ec71
```
