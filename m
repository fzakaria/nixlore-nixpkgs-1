From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Sat, 27 Sep 2025 11:00:48 +0000
Message-ID: <410730.c3341513591@nixpkgs.nixlore.dev>
In-Reply-To: <410730@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#issuecomment-3341513591
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-410730-to-release-25.05 origin/release-25.05
cd .worktree/backport-410730-to-release-25.05
git switch --create backport-410730-to-release-25.05
git cherry-pick -x 74a08886b1ae63c6ac53b54dd8cf49a761c9eef7
```
