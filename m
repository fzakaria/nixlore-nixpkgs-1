From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_11: init at 6.11
Date: Sun, 15 Sep 2024 19:48:10 +0000
Message-ID: <342117.c2351768764@nixpkgs.nixlore.dev>
In-Reply-To: <342117@nixpkgs.nixlore.dev>
References: <342117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342117#issuecomment-2351768764
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-342117-to-release-24.05 origin/release-24.05
cd .worktree/backport-342117-to-release-24.05
git switch --create backport-342117-to-release-24.05
git cherry-pick -x 5fc58c6b7a27f7705453643254ec1a090bfe649b 4e54a5a38a40315bb4b71bff068d10bc5d9fc4c4
```
