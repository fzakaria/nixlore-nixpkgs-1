From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turnon: 1.6.2 -> 2.0.0
Date: Wed, 01 Jan 2025 09:10:21 +0000
Message-ID: <367822.c2566921036@nixpkgs.nixlore.dev>
In-Reply-To: <367822@nixpkgs.nixlore.dev>
References: <367822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367822#issuecomment-2566921036
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-367822-to-release-24.11 origin/release-24.11
cd .worktree/backport-367822-to-release-24.11
git switch --create backport-367822-to-release-24.11
git cherry-pick -x aa1d45dc665330c7647aede5684f34a6497ecfaa
```
