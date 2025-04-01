From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.3.27 -> 2025.3.31
Date: Tue, 01 Apr 2025 10:10:48 +0000
Message-ID: <395110.c2768864423@nixpkgs.nixlore.dev>
In-Reply-To: <395110@nixpkgs.nixlore.dev>
References: <395110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395110#issuecomment-2768864423
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-395110-to-release-24.11 origin/release-24.11
cd .worktree/backport-395110-to-release-24.11
git switch --create backport-395110-to-release-24.11
git cherry-pick -x 4b8d970047a705a59b735fdedc8cad38a089fd0b
```
