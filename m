From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 8.2 -> 8.3
Date: Thu, 25 Apr 2024 13:32:19 +0000
Message-ID: <306348.c2077193726@nixpkgs.nixlore.dev>
In-Reply-To: <306348@nixpkgs.nixlore.dev>
References: <306348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306348#issuecomment-2077193726
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-306348-to-release-23.11 origin/release-23.11
cd .worktree/backport-306348-to-release-23.11
git switch --create backport-306348-to-release-23.11
git cherry-pick -x 818e4206559a451b682cb056637f7366054d36d1
```
