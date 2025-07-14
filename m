From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] froide-govplan: 0-unstable-2025-01-27 -> 0-unstable-2025-06-25
Date: Mon, 14 Jul 2025 06:46:56 +0000
Message-ID: <422026.c3068042531@nixpkgs.nixlore.dev>
In-Reply-To: <422026@nixpkgs.nixlore.dev>
References: <422026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422026#issuecomment-3068042531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422026-to-release-25.05 origin/release-25.05
cd .worktree/backport-422026-to-release-25.05
git switch --create backport-422026-to-release-25.05
git cherry-pick -x 9a3a54f1123cb2ae270b7af45c052985f0748fc5 7f1da3b0ae0a1168e249b95c02fdb8fd69d38e8f 9f863f5c56ec011a0406081de459f9f5fc71d90e 27c51c7c51c09280d7fc1eb575e39afbb485d84b 3d106afccc54e6cce9099ddcb57e306f79eb4704 38914c8076f2f63911c46258983b2c3f1e74f4e6 cd85e93ff776c1f347a911c7ecbb19e0d7bedda0 30b46a50bc1bbb66984cbb4961a6ddcb1c1026a0 99d4350e1241334d64ece49da7bd9a48cbf6d9dc d6e3516544e5754483496a5f6aa9c3d9e64932f3
```
