From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 20:35:22 +0000
Message-ID: <370456.c2569783794@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2569783794
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370456-to-release-24.11 origin/release-24.11
cd .worktree/backport-370456-to-release-24.11
git switch --create backport-370456-to-release-24.11
git cherry-pick -x 0371b7fb4b8d3f69f6cf7f1a7192a3c55b362006 0ebab0bccadbd38d9bc0aae3e53e9493afa9ec0b ab248be504bc38a3ea0f7409d31109b45e619224 077007a65827b7c8127458adf2c3661b91fc5545
```
