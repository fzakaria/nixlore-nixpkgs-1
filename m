From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: 0.4.35 -> 0.4.36
Date: Sat, 02 Dec 2023 16:59:37 +0000
Message-ID: <271149.c1837202738@nixpkgs.nixlore.dev>
In-Reply-To: <271149@nixpkgs.nixlore.dev>
References: <271149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271149#issuecomment-1837202738
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-271149-to-release-23.05 origin/release-23.05
cd .worktree/backport-271149-to-release-23.05
git switch --create backport-271149-to-release-23.05
git cherry-pick -x 128f0f8ade7dbadea8e108cb7adb4aee5fb1408d
```
