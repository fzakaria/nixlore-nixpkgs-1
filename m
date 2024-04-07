From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: 0.6.7 -> 0.6.9
Date: Sun, 07 Apr 2024 08:03:04 +0000
Message-ID: <296387.c2041358855@nixpkgs.nixlore.dev>
In-Reply-To: <296387@nixpkgs.nixlore.dev>
References: <296387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296387#issuecomment-2041358855
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-296387-to-release-23.11 origin/release-23.11
cd .worktree/backport-296387-to-release-23.11
git switch --create backport-296387-to-release-23.11
git cherry-pick -x fb8e5de27339bf3858c88bab9a847f6e0baad2db 3be04b33601485716f1053fbb9c4496333a62138
```
