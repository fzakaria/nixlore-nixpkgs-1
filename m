From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-cli-extensions.application-insights: init at 1.2.1
Date: Fri, 19 Jul 2024 20:46:52 +0000
Message-ID: <326386.c2240082008@nixpkgs.nixlore.dev>
In-Reply-To: <326386@nixpkgs.nixlore.dev>
References: <326386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326386#issuecomment-2240082008
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-326386-to-release-24.05 origin/release-24.05
cd .worktree/backport-326386-to-release-24.05
git switch --create backport-326386-to-release-24.05
git cherry-pick -x b3e4a53127957e47d3c89d1f0f8eafeef5340960 38276988bd97bf45cad0016dfa9affe8f9e5c47c
```
