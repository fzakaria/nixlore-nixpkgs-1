From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: 2.27.0 -> 2.27.1
Date: Mon, 09 Jun 2025 07:38:47 +0000
Message-ID: <415077.c2954953291@nixpkgs.nixlore.dev>
In-Reply-To: <415077@nixpkgs.nixlore.dev>
References: <415077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415077#issuecomment-2954953291
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-415077-to-release-25.05 origin/release-25.05
cd .worktree/backport-415077-to-release-25.05
git switch --create backport-415077-to-release-25.05
git cherry-pick -x e64838938a6f8cc0620ef6c25161d3fb9c2b1fe8 8d8285253bb1933273d011c85fb8bddb5407be37
```
