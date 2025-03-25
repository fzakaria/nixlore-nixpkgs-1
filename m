From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.5.0 -> 4.6.0
Date: Tue, 25 Mar 2025 02:27:39 +0000
Message-ID: <392572.c2749886925@nixpkgs.nixlore.dev>
In-Reply-To: <392572@nixpkgs.nixlore.dev>
References: <392572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392572#issuecomment-2749886925
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392572-to-release-24.11 origin/release-24.11
cd .worktree/backport-392572-to-release-24.11
git switch --create backport-392572-to-release-24.11
git cherry-pick -x a0ab65c18073e309c51cb8bc3faefe5946350b4b
```
