From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antares: modernize; remove electron override
Date: Sun, 27 Oct 2024 14:34:50 +0000
Message-ID: <350627.c2440048491@nixpkgs.nixlore.dev>
In-Reply-To: <350627@nixpkgs.nixlore.dev>
References: <350627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350627#issuecomment-2440048491
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-350627-to-release-24.05 origin/release-24.05
cd .worktree/backport-350627-to-release-24.05
git switch --create backport-350627-to-release-24.05
git cherry-pick -x a89407bf011bca055b7b921e2f4889cf41092609 eef5536acb98956019ae3c5a8e8b205d99822cef
```
