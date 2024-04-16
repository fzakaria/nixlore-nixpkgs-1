From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `electron_27-bin`, `electron_28-bin`, `electron_29-bin` updates
Date: Tue, 16 Apr 2024 18:18:59 +0000
Message-ID: <303726.c2059683544@nixpkgs.nixlore.dev>
In-Reply-To: <303726@nixpkgs.nixlore.dev>
References: <303726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303726#issuecomment-2059683544
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-303726-to-release-23.11 origin/release-23.11
cd .worktree/backport-303726-to-release-23.11
git switch --create backport-303726-to-release-23.11
git cherry-pick -x 1a41f44111bd79ecdd2f797c4f653f5f947f8a9e 9ebdca62d5d5a4da4740cf974e869430d57fc9d2 322fb8dde5d5d6af4c05df945c114cc808677deb
```
