From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: add extraCompatPackages
Date: Fri, 29 Mar 2024 22:50:17 +0000
Message-ID: <293564.c2027802460@nixpkgs.nixlore.dev>
In-Reply-To: <293564@nixpkgs.nixlore.dev>
References: <293564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293564#issuecomment-2027802460
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-293564-to-release-23.11 origin/release-23.11
cd .worktree/backport-293564-to-release-23.11
git switch --create backport-293564-to-release-23.11
git cherry-pick -x 93a891f0e8e0feb96090eac48d9a2d5aaad28f20
```
