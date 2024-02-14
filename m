From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.35 -> 1.0.36
Date: Wed, 14 Feb 2024 13:14:11 +0000
Message-ID: <288765.c1943745498@nixpkgs.nixlore.dev>
In-Reply-To: <288765@nixpkgs.nixlore.dev>
References: <288765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288765#issuecomment-1943745498
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288765-to-release-23.11 origin/release-23.11
cd .worktree/backport-288765-to-release-23.11
git switch --create backport-288765-to-release-23.11
git cherry-pick -x 782350f934e635ea08c00aca0ad20e757f777c3d
```
