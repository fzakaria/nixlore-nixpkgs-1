From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cloudflared: fix certificateFile credential path
Date: Sun, 18 May 2025 10:25:04 +0000
Message-ID: <403277.c2888907656@nixpkgs.nixlore.dev>
In-Reply-To: <403277@nixpkgs.nixlore.dev>
References: <403277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403277#issuecomment-2888907656
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-403277-to-release-25.05 origin/release-25.05
cd .worktree/backport-403277-to-release-25.05
git switch --create backport-403277-to-release-25.05
git cherry-pick -x 32167620461fcbfc44de5bfb7ba480bc1acc0af7
```
