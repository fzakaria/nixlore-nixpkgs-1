From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-proxy-virtwl: unstable-2023-11-28 -> unstable-2023-12-09
Date: Tue, 02 Jan 2024 17:51:16 +0000
Message-ID: <277818.c1874350905@nixpkgs.nixlore.dev>
In-Reply-To: <277818@nixpkgs.nixlore.dev>
References: <277818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277818#issuecomment-1874350905
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277818-to-release-23.11 origin/release-23.11
cd .worktree/backport-277818-to-release-23.11
git switch --create backport-277818-to-release-23.11
git cherry-pick -x 9f675b07fa9c1647838ffbaace31b785e0690d12
```
