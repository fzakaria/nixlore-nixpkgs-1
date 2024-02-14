From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.5 -> 4.2.6
Date: Wed, 14 Feb 2024 16:07:01 +0000
Message-ID: <288806.c1944140598@nixpkgs.nixlore.dev>
In-Reply-To: <288806@nixpkgs.nixlore.dev>
References: <288806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288806#issuecomment-1944140598
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-288806-to-release-23.11 origin/release-23.11
cd .worktree/backport-288806-to-release-23.11
git switch --create backport-288806-to-release-23.11
git cherry-pick -x fca54ccbf52650f380b59185cec6f14c4ad2a209
```
