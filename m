From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add myself as maintainer to a bunch of packages
Date: Fri, 03 Jan 2025 20:38:45 +0000
Message-ID: <370535.c2569787160@nixpkgs.nixlore.dev>
In-Reply-To: <370535@nixpkgs.nixlore.dev>
References: <370535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370535#issuecomment-2569787160
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-370535-to-release-24.11 origin/release-24.11
cd .worktree/backport-370535-to-release-24.11
git switch --create backport-370535-to-release-24.11
git cherry-pick -x b640889b6247d1a1b31d7337bd6688cb070273ef c9f2db61cee65889e4f8c4c23820efbbeaeaf14a 62f275380c15d15cc290b390bab0b94365c824db cb088012609a21077c465ed168aed95ef58c6a75 108a4ac0062e43cb0537fc2b68da16fa4c11d668 379ce3cd0a6f2b98d81395db7e3ec774d8d04218 0e5a5e5aa7733f3deb47d2cc41a0aaae476c6b3e d47abc02ccca4632fb2505c3586364df8ada1fb4 39d7152ace460ecd99f7084f107c65e2654e4eda 1e043445082efab8f3ae6ca7d9317246b327ff48 947554cb46e1bbe1e2b80f8c5eabcc9fc602b862 66cf8859b7fd89c6061150b32428b54ac022afd8 82f63e2294169ab6ff36af46e59f276e400da0ea 933d3d83ac1a11dd40b2d275c7928f3b7dda6bb4 16686e5ac4928afe18d2ad827103e0fc31471c42 97d3e396030b522a3f84ad32d00d8ef19533fea0 bdeb0475faf6b136b5b07ddf6c75a9e37b3838ab ec7571253026a5f2a62d98e8545aa4d54cda2769 af87fffd79480c7f2474f855bcb7670d5c21de60 f8a929ca36c6e3ea3130f80a20e08df57b06ed8c d99385401e1cce1c90b4fe0211dff85657982f41
```
