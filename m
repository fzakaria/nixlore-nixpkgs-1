From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-about: 0.6.5 -> 0.6.6
Date: Tue, 10 Dec 2024 07:59:07 +0000
Message-ID: <363647.c2530718871@nixpkgs.nixlore.dev>
In-Reply-To: <363647@nixpkgs.nixlore.dev>
References: <363647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363647#issuecomment-2530718871
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-363647-to-release-24.05 origin/release-24.05
cd .worktree/backport-363647-to-release-24.05
git switch --create backport-363647-to-release-24.05
git cherry-pick -x 0cbe48b03fe41765331f581c866764d5d455ecfc
```
