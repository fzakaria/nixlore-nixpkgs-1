From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Sun, 26 May 2024 21:41:37 +0000
Message-ID: <295155.r2079785207@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#pullrequestreview-2079785207
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295155` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- himitsu-firefox

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  17 packages built:

- bonsai
- hare
- hare.man
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-png
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- haredo
- haredo.man
- haredoc
- haredoc.man
- himitsu
- treecat
- treecat.man

also tested on x86_64-linux:
```
nom-build nixpkgs -A pkgsCross.riscv64.bonsai -A pkgsCross.riscv64.hareHook -A pkgsCross.riscv64.hareThirdParty.hare-compress -A pkgsCross.riscv64.hareThirdParty.hare-ev -A pkgsCross.riscv64.hareThirdParty.hare-json -A pkgsCross.riscv64.hareThirdParty.hare-png -A pkgsCross.riscv64.hareThirdParty.hare-ssh -A pkgsCross.riscv64.hareThirdParty.hare-toml -A pkgsCross.riscv64.haredo -A pkgsCross.riscv64.haredoc -A pkgsCross.riscv64.himitsu -A pkgsCross.riscv64.treecat -A pkgsCross.aarch64-multiplatform.bonsai -A pkgsCross.aarch64-multiplatform.hareHook -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-compress -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-ev -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-json -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-png -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-ssh -A pkgsCross.aarch64-multiplatform.hareThirdParty.hare-toml -A pkgsCross.aarch64-multiplatform.haredo -A pkgsCross.aarch64-multiplatform.haredoc -A pkgsCross.aarch64-multiplatform.himitsu -A pkgsCross.aarch64-multiplatform.treecat
```
notes:

* 86ae868f0340a571696bb3f9dd6b2fa5153261d2 seems to unset HARECACHE without adding hareHook, is this intentional?
