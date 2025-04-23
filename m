From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin-unwrapped: 137.0b10 -> 138.0b8
Date: Wed, 23 Apr 2025 20:35:59 +0000
Message-ID: <396854.c2825447737@nixpkgs.nixlore.dev>
In-Reply-To: <396854@nixpkgs.nixlore.dev>
References: <396854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396854#issuecomment-2825447737
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-396854-to-release-24.11 origin/release-24.11
cd .worktree/backport-396854-to-release-24.11
git switch --create backport-396854-to-release-24.11
git cherry-pick -x ade0715c9dc8eb91f1dbab89dd2cc9be9487d52d
```
