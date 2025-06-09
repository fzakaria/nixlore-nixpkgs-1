From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-unwrapped: 1.10.1 -> 1.11
Date: Mon, 09 Jun 2025 09:06:18 +0000
Message-ID: <415154.c2955156376@nixpkgs.nixlore.dev>
In-Reply-To: <415154@nixpkgs.nixlore.dev>
References: <415154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415154#issuecomment-2955156376
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-415154-to-release-24.11 origin/release-24.11
cd .worktree/backport-415154-to-release-24.11
git switch --create backport-415154-to-release-24.11
git cherry-pick -x 0656506b748ba63352b5d0c8514228ff3f79e83a
```
