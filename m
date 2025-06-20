From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ci: init
Date: Fri, 20 Jun 2025 12:00:38 +0000
Message-ID: <416459.c2991257699@nixpkgs.nixlore.dev>
In-Reply-To: <416459@nixpkgs.nixlore.dev>
References: <416459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416459#issuecomment-2991257699
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-416459-to-release-24.11 origin/release-24.11
cd .worktree/backport-416459-to-release-24.11
git switch --create backport-416459-to-release-24.11
git cherry-pick -x a2404e557b2a63efd2652a5461dab9676afcc0c0 ec9986a919ddae50d68e1bce77dcfd97a06a586a
```
