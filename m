From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpressPackages.plugins.hcaptcha-for-forms-and-more: init at 4.1.1
Date: Fri, 10 May 2024 12:07:56 +0000
Message-ID: <310100.c2104495305@nixpkgs.nixlore.dev>
In-Reply-To: <310100@nixpkgs.nixlore.dev>
References: <310100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310100#issuecomment-2104495305
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-310100-to-release-23.11 origin/release-23.11
cd .worktree/backport-310100-to-release-23.11
git switch --create backport-310100-to-release-23.11
git cherry-pick -x a310205af4dd086f041dc66d1a491f92b1075dd0
```
