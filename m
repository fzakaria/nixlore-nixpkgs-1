From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorbis-tools: 1.4.2 -> 1.4.3
Date: Mon, 28 Apr 2025 14:40:07 +0000
Message-ID: <399564.c2835481482@nixpkgs.nixlore.dev>
In-Reply-To: <399564@nixpkgs.nixlore.dev>
References: <399564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399564#issuecomment-2835481482
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399564-to-release-24.11 origin/release-24.11
cd .worktree/backport-399564-to-release-24.11
git switch --create backport-399564-to-release-24.11
git cherry-pick -x 054c9b908c60968b33fc573416e4ccee8d4ce668
```
