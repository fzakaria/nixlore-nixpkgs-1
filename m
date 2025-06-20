From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.131.0 -> 1.132.0
Date: Fri, 20 Jun 2025 20:35:52 +0000
Message-ID: <417990.c2992716083@nixpkgs.nixlore.dev>
In-Reply-To: <417990@nixpkgs.nixlore.dev>
References: <417990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417990#issuecomment-2992716083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417990-to-release-25.05 origin/release-25.05
cd .worktree/backport-417990-to-release-25.05
git switch --create backport-417990-to-release-25.05
git cherry-pick -x 22b74b95bcaf58836957f2ecb8bd9baafacc7da1 83ef4fc3871086eb93bebd10adcf2a7cdd3c3f97 939b7583daf4a62838fc089e6b5a1db196360c81
```
