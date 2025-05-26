From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_15: init at 6.15
Date: Mon, 26 May 2025 14:51:46 +0000
Message-ID: <411046.c2910002793@nixpkgs.nixlore.dev>
In-Reply-To: <411046@nixpkgs.nixlore.dev>
References: <411046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411046#issuecomment-2910002793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-411046-to-release-24.11 origin/release-24.11
cd .worktree/backport-411046-to-release-24.11
git switch --create backport-411046-to-release-24.11
git cherry-pick -x a4eed1fa7941b174a6111c61ef3d41bbdfbbfd53
```
