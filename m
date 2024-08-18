From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GitLab test reliably hangs with erofs-utils 1.8.1
Date: Sun, 18 Aug 2024 13:55:55 +0000
Message-ID: <335611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335611
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log: https://hydra.nixos.org/build/269883391/nixlog/20/tail

Update PR: https://github.com/NixOS/nixpkgs/pull/334894

Revert PR: https://github.com/NixOS/nixpkgs/pull/335604

This blocked the channel. It seems most likely to be an upstream regression. There’s nothing obvious in [the changelog](https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/tree/ChangeLog?h=v1.8.1). Probably we’ll have to report it upstream and/or peruse the [commit log](https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/log/?h=v1.8.1).

cc @ehmry @nikstur @jmbaur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335611
