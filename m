From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: 0.4.6 -> 0.4.8, cross-compilation support
Date: Thu, 27 Jun 2024 18:51:30 +0000
Message-ID: <288422.c2195459372@nixpkgs.nixlore.dev>
In-Reply-To: <288422@nixpkgs.nixlore.dev>
References: <288422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288422#issuecomment-2195459372
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-288422-to-release-24.05 origin/release-24.05
cd .worktree/backport-288422-to-release-24.05
git switch --create backport-288422-to-release-24.05
git cherry-pick -x 4d58d59beb8636911088704d940dd2ca03c013f6 e36b4564d2860f2d61fbf7631c77ebc324a437e9
```
