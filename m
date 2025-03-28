From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.03.26 -> 2025.03.27
Date: Fri, 28 Mar 2025 10:25:38 +0000
Message-ID: <393866.c2760850234@nixpkgs.nixlore.dev>
In-Reply-To: <393866@nixpkgs.nixlore.dev>
References: <393866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393866#issuecomment-2760850234
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-393866-to-release-24.11 origin/release-24.11
cd .worktree/backport-393866-to-release-24.11
git switch --create backport-393866-to-release-24.11
git cherry-pick -x 29772c81d1486dcdcb8867f11cd4a6ac867354b6
```
