From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-128-unwrapped: 128.9.1esr -> 128.9.2esr
Date: Fri, 18 Apr 2025 21:03:38 +0000
Message-ID: <399402.c2816191131@nixpkgs.nixlore.dev>
In-Reply-To: <399402@nixpkgs.nixlore.dev>
References: <399402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399402#issuecomment-2816191131
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-399402-to-release-24.11 origin/release-24.11
cd .worktree/backport-399402-to-release-24.11
git switch --create backport-399402-to-release-24.11
git cherry-pick -x fd45f4f4d3bf0fed5da5b349bc045f61573002e6
```
