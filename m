From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetty_12: 12.0.11 -> 12.0.12, jetty_11: 11.0.22 -> 11.0.23
Date: Thu, 05 Sep 2024 15:17:49 +0000
Message-ID: <337221.c2331990057@nixpkgs.nixlore.dev>
In-Reply-To: <337221@nixpkgs.nixlore.dev>
References: <337221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337221#issuecomment-2331990057
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-337221-to-release-24.05 origin/release-24.05
cd .worktree/backport-337221-to-release-24.05
git switch --create backport-337221-to-release-24.05
git cherry-pick -x f08553d2f90e1aa80408579afa52ad8ab04bcb83 b409a1c3bd334bb8940e024a611abe1f823ae9c7
```
