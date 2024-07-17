From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetty_11: 11.0.20 -> 11.0.22, jetty_12: 12.0.9 -> 12.0.11
Date: Wed, 17 Jul 2024 01:50:51 +0000
Message-ID: <327182.c2232170464@nixpkgs.nixlore.dev>
In-Reply-To: <327182@nixpkgs.nixlore.dev>
References: <327182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327182#issuecomment-2232170464
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-327182-to-release-24.05 origin/release-24.05
cd .worktree/backport-327182-to-release-24.05
git switch --create backport-327182-to-release-24.05
git cherry-pick -x 8ba624c7192622a3a26908bcc8c9cb073702b97d fa9c8bb1b14c035f6bcd4284020f0088a1be744a f0e575ba95603472f3ebb137bdf63f4cdfd35811 96829d14b785b1fe9c82b1e5a5e64261216a2ae1
```
