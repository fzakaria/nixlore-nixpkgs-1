From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.2.0-qt6 -> 1.3.0-qt6
Date: Mon, 12 May 2025 21:44:09 +0000
Message-ID: <404963.c2874274217@nixpkgs.nixlore.dev>
In-Reply-To: <404963@nixpkgs.nixlore.dev>
References: <404963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404963#issuecomment-2874274217
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-404963-to-release-24.11 origin/release-24.11
cd .worktree/backport-404963-to-release-24.11
git switch --create backport-404963-to-release-24.11
git cherry-pick -x 11f8d162a742de88871d2c24e1fbb4c249f490db
```
