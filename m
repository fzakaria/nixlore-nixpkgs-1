From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: 7.1.1-46 -> 7.1.1-47
Date: Wed, 02 Apr 2025 11:38:07 +0000
Message-ID: <394775.c2772287395@nixpkgs.nixlore.dev>
In-Reply-To: <394775@nixpkgs.nixlore.dev>
References: <394775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394775#issuecomment-2772287395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-394775-to-release-24.11 origin/release-24.11
cd .worktree/backport-394775-to-release-24.11
git switch --create backport-394775-to-release-24.11
git cherry-pick -x 633a006324b34f547dc2223fb0f8164140b66252 ae4ecd0b0b316acf60583747b40ee3012ab8abc7
```
