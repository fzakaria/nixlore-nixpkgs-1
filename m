From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 6.3.1 -> 6.3.2
Date: Sat, 27 Apr 2024 10:20:50 +0000
Message-ID: <306850.c2080442933@nixpkgs.nixlore.dev>
In-Reply-To: <306850@nixpkgs.nixlore.dev>
References: <306850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306850#issuecomment-2080442933
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-306850-to-release-23.11 origin/release-23.11
cd .worktree/backport-306850-to-release-23.11
git switch --create backport-306850-to-release-23.11
git cherry-pick -x 1af4a76beaf7403f816d42fc8ec85614be54d41c
```
