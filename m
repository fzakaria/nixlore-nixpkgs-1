From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-cli: 2.2.6 -> 2.2.7
Date: Tue, 11 Feb 2025 06:24:41 +0000
Message-ID: <380010.c2649901593@nixpkgs.nixlore.dev>
In-Reply-To: <380010@nixpkgs.nixlore.dev>
References: <380010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380010#issuecomment-2649901593
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-380010-to-release-24.11 origin/release-24.11
cd .worktree/backport-380010-to-release-24.11
git switch --create backport-380010-to-release-24.11
git cherry-pick -x 14a9b932cd0e871d559086c8dd674d3e045df289
```
