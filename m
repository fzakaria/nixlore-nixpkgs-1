From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.58 -> 2.4.59
Date: Fri, 05 Apr 2024 03:10:30 +0000
Message-ID: <301589.c2038761092@nixpkgs.nixlore.dev>
In-Reply-To: <301589@nixpkgs.nixlore.dev>
References: <301589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301589#issuecomment-2038761092
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-301589-to-release-23.11 origin/release-23.11
cd .worktree/backport-301589-to-release-23.11
git switch --create backport-301589-to-release-23.11
git cherry-pick -x 331f875bded4c76bff24d73c77f27e945a56eaa2
```
