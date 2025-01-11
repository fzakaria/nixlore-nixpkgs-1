From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] workflows: small refactors
Date: Sat, 11 Jan 2025 14:02:18 +0000
Message-ID: <371216.c2585278948@nixpkgs.nixlore.dev>
In-Reply-To: <371216@nixpkgs.nixlore.dev>
References: <371216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371216#issuecomment-2585278948
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-371216-to-release-24.11 origin/release-24.11
cd .worktree/backport-371216-to-release-24.11
git switch --create backport-371216-to-release-24.11
git cherry-pick -x aa7335ca5f80f7d249bd7870d3d4cfd8ed79bb88 4d00c68aa42ef56c4be7a9692fdd5b035d134dfe fcb24b90d0704cd4511c9bb1b6be87f1e616bc17 72fd375d1c6685cf1e6cbaf1142f86fafc33103c 88afad8833aba51d5d24d2f667ab8eea2f9508cd 94c4c7bd3b886b7dcd408d01f60ad9964c6ef62b b64d5e1c0c6e2af9ddfc323866b7195d47a01256 58f8c536c66e6e6d62978885caf61d276df872d6 51b8ad219198913429c793511dff71c99e7979a0 ba09688dc88ac88a46a75412a1b72affcca16471 3e9f5c05eacaa83dab454c97b55c852f5337225e 9ea74225cc448f708c514ee03206323d732f122d
```
