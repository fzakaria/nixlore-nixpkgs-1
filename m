From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armitage: patch for Gradle 8
Date: Wed, 30 Oct 2024 22:57:20 +0000
Message-ID: <352285.c2448621062@nixpkgs.nixlore.dev>
In-Reply-To: <352285@nixpkgs.nixlore.dev>
References: <352285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352285#issuecomment-2448621062
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-352285-to-release-24.05 origin/release-24.05
cd .worktree/backport-352285-to-release-24.05
git switch --create backport-352285-to-release-24.05
git cherry-pick -x 0944fc3af9e6624c44ceeffa38f426386d9e620b
```
