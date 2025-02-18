From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortivpn: 1.22.1 -> 1.23.1
Date: Tue, 18 Feb 2025 21:40:50 +0000
Message-ID: <383130.c2666987946@nixpkgs.nixlore.dev>
In-Reply-To: <383130@nixpkgs.nixlore.dev>
References: <383130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383130#issuecomment-2666987946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-383130-to-release-24.11 origin/release-24.11
cd .worktree/backport-383130-to-release-24.11
git switch --create backport-383130-to-release-24.11
git cherry-pick -x faf21a9627612082ae91124e5ea316bd82168472 cfca2520cd19ece9da40f5180d4d334bf06bec89
```
