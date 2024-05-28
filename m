From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfplumber: Enable tests depending on ghostscript
Date: Tue, 28 May 2024 21:57:10 +0000
Message-ID: <314601.c2136172871@nixpkgs.nixlore.dev>
In-Reply-To: <314601@nixpkgs.nixlore.dev>
References: <314601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314601#issuecomment-2136172871
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-314601-to-release-24.05 origin/release-24.05
cd .worktree/backport-314601-to-release-24.05
git switch --create backport-314601-to-release-24.05
git cherry-pick -x e077c8a077cbcaa41c47f302fb36108211d77c7e
```
