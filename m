From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add electron-chromedriver
Date: Thu, 25 Jul 2024 12:32:29 +0000
Message-ID: <309387.c2250212376@nixpkgs.nixlore.dev>
In-Reply-To: <309387@nixpkgs.nixlore.dev>
References: <309387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309387#issuecomment-2250212376
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-309387-to-release-24.05 origin/release-24.05
cd .worktree/backport-309387-to-release-24.05
git switch --create backport-309387-to-release-24.05
git cherry-pick -x 9fdd1c1e586c337abdf881f51b0088f234a55b34 8012d2fdefa632a416af503213156a7022839359 ca66c0dadbc164e4c7b7c6d6ee80d4daf92e810b
```
