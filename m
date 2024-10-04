From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernel updates for 2024-10-04
Date: Fri, 04 Oct 2024 17:31:37 +0000
Message-ID: <346452.c2394209096@nixpkgs.nixlore.dev>
In-Reply-To: <346452@nixpkgs.nixlore.dev>
References: <346452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346452#issuecomment-2394209096
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-346452-to-release-24.05 origin/release-24.05
cd .worktree/backport-346452-to-release-24.05
git switch --create backport-346452-to-release-24.05
git cherry-pick -x d7fc6b3d1e5adf4370a71ee3801153cfc95d32f5 a3a38442c3e8afc98ff6ab74e6da22b197bdb5ec 31114886f2cb670cecc9cc5a39cafd9642b13d0f 0cae3b65e2641fbe85ce79ee385f7a907e513dab 748148ac98633be9d07fe6d7fae6c66b364e0ada 9864180cdd6546654e28f5a3e72edcab852425ca debb6d9df4e6a874a61da81e5f24ea87734945c7
```
