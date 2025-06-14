From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.3.6 -> 4.4.0
Date: Sat, 14 Jun 2025 07:18:11 +0000
Message-ID: <415963.c2972406351@nixpkgs.nixlore.dev>
In-Reply-To: <415963@nixpkgs.nixlore.dev>
References: <415963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415963#issuecomment-2972406351
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415963-to-release-24.11 origin/release-24.11
cd .worktree/backport-415963-to-release-24.11
git switch --create backport-415963-to-release-24.11
git cherry-pick -x 6df9098ba1cd8d44a423d0d8a96539911d1b47c6
```
