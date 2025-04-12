From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: april 2025 updates
Date: Sat, 12 Apr 2025 13:06:52 +0000
Message-ID: <397756.c2798825544@nixpkgs.nixlore.dev>
In-Reply-To: <397756@nixpkgs.nixlore.dev>
References: <397756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397756#issuecomment-2798825544
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-397756-to-release-24.11 origin/release-24.11
cd .worktree/backport-397756-to-release-24.11
git switch --create backport-397756-to-release-24.11
git cherry-pick -x 568d2e6ab809d14b1c23af26061fea2ea9bb31af 569b88b27143ee162cb53cb4a2dd1091915bcc63 cbdad8704f12f459636f11a65aef880a9cb82563 be9c47e30185b5c9c9ba40f873c6c23b34f7ba31 a38bbfceaddee946b043d6e1cbc899aabe6a5772 c1504f7f73ad0db161b068ad9166bdd286c30bf3 9ccf77ef211cfc925aa4d1df55260922d2642d31 df2521f4790b17395169d98a49269ba9fdac8bed f14a52c81dd682cc6a9f25d6ed91ed654813ccf4 11dac07613a1908c63a3271774d789be26138587 700e5d898db1a75a18fe95244dfd8194549f34f3
```
