From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.3.31 -> 2025.4.30
Date: Thu, 01 May 2025 16:04:12 +0000
Message-ID: <403178.c2845145106@nixpkgs.nixlore.dev>
In-Reply-To: <403178@nixpkgs.nixlore.dev>
References: <403178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403178#issuecomment-2845145106
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-403178-to-release-24.11 origin/release-24.11
cd .worktree/backport-403178-to-release-24.11
git switch --create backport-403178-to-release-24.11
git cherry-pick -x 6cca3aedf639860a7575c572b6b93bb342420c52
```
