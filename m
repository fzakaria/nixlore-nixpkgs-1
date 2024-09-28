From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: libxml 2.13 compatibility
Date: Sat, 28 Sep 2024 19:40:37 +0000
Message-ID: <334411.c2380876116@nixpkgs.nixlore.dev>
In-Reply-To: <334411@nixpkgs.nixlore.dev>
References: <334411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334411#issuecomment-2380876116
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-334411-to-release-24.05 origin/release-24.05
cd .worktree/backport-334411-to-release-24.05
git switch --create backport-334411-to-release-24.05
git cherry-pick -x fa088a9477b35d8e36c8204c35fc574eaffe0190
```
