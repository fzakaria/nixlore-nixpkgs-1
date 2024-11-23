From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: update to new darwin SDK pattern
Date: Sat, 23 Nov 2024 03:36:23 +0000
Message-ID: <357745.c2495274550@nixpkgs.nixlore.dev>
In-Reply-To: <357745@nixpkgs.nixlore.dev>
References: <357745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357745#issuecomment-2495274550
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-357745-to-release-24.11 origin/release-24.11
cd .worktree/backport-357745-to-release-24.11
git switch --create backport-357745-to-release-24.11
git cherry-pick -x ed8e72640cb29a8792e99b7aabc740ccd7ebb7fb
```
