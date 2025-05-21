From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 9.3.1 -> 9.3.2
Date: Wed, 21 May 2025 09:22:58 +0000
Message-ID: <408587.c2897241143@nixpkgs.nixlore.dev>
In-Reply-To: <408587@nixpkgs.nixlore.dev>
References: <408587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408587#issuecomment-2897241143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-408587-to-release-25.05 origin/release-25.05
cd .worktree/backport-408587-to-release-25.05
git switch --create backport-408587-to-release-25.05
git cherry-pick -x e179b1a61eb580b80a208b25b21917fcb43c1e71 fb8a3dc232c15a22e1835a89a49a7f708253676f
```
