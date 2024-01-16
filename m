From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: fix desktop file
Date: Tue, 16 Jan 2024 20:19:50 +0000
Message-ID: <281319.c1894452545@nixpkgs.nixlore.dev>
In-Reply-To: <281319@nixpkgs.nixlore.dev>
References: <281319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281319#issuecomment-1894452545
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-281319-to-release-23.11 origin/release-23.11
cd .worktree/backport-281319-to-release-23.11
git switch --create backport-281319-to-release-23.11
git cherry-pick -x ae8abf36cfcdad2ccc3bf3e9c4ca7089021c51e7
```
