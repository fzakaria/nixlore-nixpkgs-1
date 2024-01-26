From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11.legacy_390: fix bug
Date: Fri, 26 Jan 2024 22:58:18 +0000
Message-ID: <277694.c1912802838@nixpkgs.nixlore.dev>
In-Reply-To: <277694@nixpkgs.nixlore.dev>
References: <277694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277694#issuecomment-1912802838
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277694-to-release-23.11 origin/release-23.11
cd .worktree/backport-277694-to-release-23.11
git switch --create backport-277694-to-release-23.11
git cherry-pick -x 50bfc776d4e898528d46aa98ed29bb7e10fdc4bf
```
