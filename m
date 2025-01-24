From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.2.24 - 1.2.25
Date: Fri, 24 Jan 2025 19:22:54 +0000
Message-ID: <375377.c2613228867@nixpkgs.nixlore.dev>
In-Reply-To: <375377@nixpkgs.nixlore.dev>
References: <375377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375377#issuecomment-2613228867
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-375377-to-release-24.11 origin/release-24.11
cd .worktree/backport-375377-to-release-24.11
git switch --create backport-375377-to-release-24.11
git cherry-pick -x f6f924f16877b80511ad470e84657e47415d2463
```
