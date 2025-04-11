From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smpmgr: init at 0.11.0, python312Packages.smpclient: init at 4.4.2, python312Packages.smp: init at 3.3.1
Date: Fri, 11 Apr 2025 00:13:25 +0000
Message-ID: <389115.c2795470675@nixpkgs.nixlore.dev>
In-Reply-To: <389115@nixpkgs.nixlore.dev>
References: <389115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389115#issuecomment-2795470675
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389115-to-release-24.11 origin/release-24.11
cd .worktree/backport-389115-to-release-24.11
git switch --create backport-389115-to-release-24.11
git cherry-pick -x 81c4342563fe3e9b686d3919be5038db83b4f3bf 38fb09df80322c6e0bffc45d71df3e072f64a321 c4f3b5762e18add70c11d8db0a9a2673e75d896a
```
