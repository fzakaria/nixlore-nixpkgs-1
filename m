From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.1.11.1545 -> 6.2.0.1855
Date: Tue, 01 Oct 2024 16:44:01 +0000
Message-ID: <344171.c2386493779@nixpkgs.nixlore.dev>
In-Reply-To: <344171@nixpkgs.nixlore.dev>
References: <344171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344171#issuecomment-2386493779
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344171-to-release-24.05 origin/release-24.05
cd .worktree/backport-344171-to-release-24.05
git switch --create backport-344171-to-release-24.05
git cherry-pick -x 4ad5c9d942bdb77c456b428555993395cbef367d
```
