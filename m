From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_{110,111}{,-bin}: update
Date: Sat, 10 May 2025 19:35:15 +0000
Message-ID: <389052.c2869125337@nixpkgs.nixlore.dev>
In-Reply-To: <389052@nixpkgs.nixlore.dev>
References: <389052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389052#issuecomment-2869125337
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389052-to-release-24.11 origin/release-24.11
cd .worktree/backport-389052-to-release-24.11
git switch --create backport-389052-to-release-24.11
git cherry-pick -x 80ba690907467b4554e9adff17cd7e1c8f6a1fae c8ece57f16276862944dd21e268d86a896a33d34 f105c8e97340544d1dc6fdade03b33dbe224c23c ea4edc44cce55416794c4254f08d46b78a46b9ae
```
