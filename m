From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.composer: 2.7.6 -> 2.7.7
Date: Tue, 11 Jun 2024 06:15:05 +0000
Message-ID: <318910.c2159878509@nixpkgs.nixlore.dev>
In-Reply-To: <318910@nixpkgs.nixlore.dev>
References: <318910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318910#issuecomment-2159878509
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-318910-to-release-23.11 origin/release-23.11
cd .worktree/backport-318910-to-release-23.11
git switch --create backport-318910-to-release-23.11
git cherry-pick -x ca86b54f8d533a4a2de6ee522d79c395a622c6d0
```
