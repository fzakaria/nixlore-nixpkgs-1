From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Tue, 28 May 2024 17:02:52 +0000
Message-ID: <315121.c2135730232@nixpkgs.nixlore.dev>
In-Reply-To: <315121@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#issuecomment-2135730232
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-315121-to-release-23.11 origin/release-23.11
cd .worktree/backport-315121-to-release-23.11
git switch --create backport-315121-to-release-23.11
git cherry-pick -x 9f18414c6b7daa5b83210984bfb124e4f7c3340e 3fb6880a9949dba1c40ef5811568e260bea1c1ba 979e6398aaa178d2542dbd856b2283bc38aad4f3 e192371fb05ff4f9ed9729610d1b01f581ef03f4 a21294b60b45847b27b227e5d5876e71e3a00d72 d1635db20cf65028ac48926281599a9b86e6513d 99017dc454f21e9343922d58d7fcb51816e57f42 d4d3f7bfb0c8db4addc4246ca47cb3b9a2a81e9a aa5556d0ae4b63e7035d1aed6b06e62202ae9b40 3b26c0fc145825df5da637380fd8ab5e22b840d7 90e6b1f3777c2d7b0fb8f6ca78f96b7c68ebf5d4 e756e6ab57a0a6423bfcdb356399c7720526c9d1 e2326d3d20cb5278c7355e477063f8d21d386c8b
```
