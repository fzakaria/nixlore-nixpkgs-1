From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: remove rustc runtime dependency from gitlab-glfm-markdown
Date: Fri, 02 Feb 2024 15:10:39 +0000
Message-ID: <285800.c1924072601@nixpkgs.nixlore.dev>
In-Reply-To: <285800@nixpkgs.nixlore.dev>
References: <285800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285800#issuecomment-1924072601
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-285800-to-release-23.11 origin/release-23.11
cd .worktree/backport-285800-to-release-23.11
git switch --create backport-285800-to-release-23.11
git cherry-pick -x ca91777ffade69b63d898baf84b2334455d97c30
```
