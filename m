From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: 4.8.0 -> 4.8.1
Date: Tue, 30 Jan 2024 23:47:33 +0000
Message-ID: <276207.c1918103531@nixpkgs.nixlore.dev>
In-Reply-To: <276207@nixpkgs.nixlore.dev>
References: <276207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276207#issuecomment-1918103531
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-276207-to-release-23.11 origin/release-23.11
cd .worktree/backport-276207-to-release-23.11
git switch --create backport-276207-to-release-23.11
git cherry-pick -x 5ca9a64f2ea7305e54451600e4bd6d595da9cae9
```
