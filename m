From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stats: 2.11.11 -> 2.11.14, refactor `meta.maintainers` and quote paths
Date: Wed, 16 Oct 2024 12:09:31 +0000
Message-ID: <348316.c2416636380@nixpkgs.nixlore.dev>
In-Reply-To: <348316@nixpkgs.nixlore.dev>
References: <348316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348316#issuecomment-2416636380
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-348316-to-release-24.05 origin/release-24.05
cd .worktree/backport-348316-to-release-24.05
git switch --create backport-348316-to-release-24.05
git cherry-pick -x 656cbc4679c7725760c0175442e0749bba568025 a96c2506cf63c6d526339a2c71be664d3dfcea5f 272bb210c3e9cdf953ec66a878359f97d3cc59a5
```
