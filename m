From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] signal-desktop-bin(x86_64-linux; aarch64-linux; darwin): 7.52.0 -> 7.55.0
Date: Sat, 24 May 2025 23:45:13 +0000
Message-ID: <403255.c2907450857@nixpkgs.nixlore.dev>
In-Reply-To: <403255@nixpkgs.nixlore.dev>
References: <403255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403255#issuecomment-2907450857
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403255-to-release-24.11 origin/release-24.11
cd .worktree/backport-403255-to-release-24.11
git switch --create backport-403255-to-release-24.11
git cherry-pick -x 0a51a163ca3eea7483244decefeee662dcde2694 1ca8ec60b04d7c274be11d9f8e1858ac469fc85b 869289b1bac186f058afa8de5ecbb7fe0695ac67 f36c564937b99661a74e2343b4291043b33079a7 28eb5dec4b034989cf758f74a1ea976c9c43594d
```
