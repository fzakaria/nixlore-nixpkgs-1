From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] casadi: init at 3.6.6
Date: Tue, 29 Oct 2024 11:43:36 +0000
Message-ID: <331343.c2443982669@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343#issuecomment-2443982669
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-331343-to-release-24.05 origin/release-24.05
cd .worktree/backport-331343-to-release-24.05
git switch --create backport-331343-to-release-24.05
git cherry-pick -x 8b807a89ffbe4e9059af10ea1c13e7bb42f9c953 1c48fcff9c43a00a965e044df8fe226a1a4f781d 59573a150243af7582b277e1c972d5f1e885bb48 2064b01da307387d0546511157dd023d3b3c0017 af6c05456c406430736eb4de5dd8c4aaac9f5c82 640f5d612bebe755f2a69992fff7d23a8d2a8fd5 f7ea2a5f25a5ecde786acfcaa747c7cb58ee1d14 38f97d09b303d523098764f8b8b77f79871aeaa1 7788dbb2e53677e9f4029960d909108b3dcc007a 05fb9b070f5eede965f8b6e867a7ace0eef824ad e006f8483ebec4170f15431df4fcb2d04970efc3 7c9c23c5970ff42028195b70a58ba79168df6514 73f6b8ac942f8caa72f81142c57bc256227ffe42 5cdcd1a2051bb0013cc3e1e8f2bac4f7493f8235
```
