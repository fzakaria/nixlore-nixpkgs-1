From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: fix `webgpu` support
Date: Thu, 17 Oct 2024 16:29:35 +0000
Message-ID: <349116.c2419998936@nixpkgs.nixlore.dev>
In-Reply-To: <349116@nixpkgs.nixlore.dev>
References: <349116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349116#issuecomment-2419998936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349116-to-release-24.05 origin/release-24.05
cd .worktree/backport-349116-to-release-24.05
git switch --create backport-349116-to-release-24.05
git cherry-pick -x d41ca97ddc1e3e47c12e9fa25b06d0cf67095635
```
