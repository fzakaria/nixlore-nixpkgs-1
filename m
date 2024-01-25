From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Thu, 25 Jan 2024 14:22:10 +0000
Message-ID: <266283.c1910313141@nixpkgs.nixlore.dev>
In-Reply-To: <266283@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#issuecomment-1910313141
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-266283-to-release-23.11 origin/release-23.11
cd .worktree/backport-266283-to-release-23.11
git switch --create backport-266283-to-release-23.11
git cherry-pick -x cefe8f0668249d69834c7a429410b0ac3fe536c7 e37552b8fa859f0ff499485bd643801c94137332 5d85f0eee8417f340424e20345e8ccb86929a73f f3fb9a9134efb8f1328fa78523c6bc75af649c7a
```
