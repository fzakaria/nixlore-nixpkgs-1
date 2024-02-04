From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: update
Date: Sun, 04 Feb 2024 09:10:00 +0000
Message-ID: <284685.c1925646309@nixpkgs.nixlore.dev>
In-Reply-To: <284685@nixpkgs.nixlore.dev>
References: <284685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284685#issuecomment-1925646309
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284685-to-release-23.11 origin/release-23.11
cd .worktree/backport-284685-to-release-23.11
git switch --create backport-284685-to-release-23.11
git cherry-pick -x b4c743066d9beb6eab5283a6b36f5348fe27885f bcc7e4cd4ccb4745940a2722093f6e579e1595fe 15dce9735a6140d5a7d59888698a6d3cd6512376
```
