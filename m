From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.14 -> 0.7.15
Date: Wed, 25 Jun 2025 19:30:54 +0000
Message-ID: <419921.c3005910094@nixpkgs.nixlore.dev>
In-Reply-To: <419921@nixpkgs.nixlore.dev>
References: <419921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419921#issuecomment-3005910094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-419921-to-release-25.05 origin/release-25.05
cd .worktree/backport-419921-to-release-25.05
git switch --create backport-419921-to-release-25.05
git cherry-pick -x f2729d852c04e595b3e7051f87f65403b695a8bf
```
