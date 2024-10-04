From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: repeatable treewides
Date: Fri, 04 Oct 2024 15:38:38 +0000
Message-ID: <346453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346453
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a overview/tracking issue for various easy-to-grep and possibly scriptable janitor treewides, that address mostly benign issues that are prone to slip through review and pile up. Please do link other treewides that fit the bill.

Please don't bog down this issue with by-name migrations, `meta.mainProgram` additions and `with lib` removal spam :+1:  _(unless their creation and testing is fully scripted, enabling full tree coverage and near zero toil)_

A major goal of mine with these treewides is to reduce the "need" for reviewers to block PRs with nits, and instead feel safe that such minor issues will be addressed later with automation.

* https://github.com/NixOS/nixpkgs/pull/384334
* https://github.com/NixOS/nixpkgs/pull/377184
* https://github.com/NixOS/nixpkgs/pull/368177
* https://github.com/NixOS/nixpkgs/pull/365186
* https://github.com/NixOS/nixpkgs/pull/350195
* https://github.com/NixOS/nixpkgs/pull/347678
* https://github.com/NixOS/nixpkgs/pull/345778
* https://github.com/NixOS/nixpkgs/pull/345232
* https://github.com/NixOS/nixpkgs/pull/341924
* https://github.com/NixOS/nixpkgs/pull/341423
* https://github.com/NixOS/nixpkgs/pull/341407
* ~~https://github.com/NixOS/nixpkgs/pull/338301~~
* https://github.com/NixOS/nixpkgs/pull/336743
* https://github.com/NixOS/nixpkgs/pull/336172
* https://github.com/NixOS/nixpkgs/pull/335636
* https://github.com/NixOS/nixpkgs/pull/331855
* https://github.com/NixOS/nixpkgs/pull/331770
* https://github.com/NixOS/nixpkgs/pull/314635
* https://github.com/NixOS/nixpkgs/pull/310169
* https://github.com/NixOS/nixpkgs/pull/305642
* https://github.com/NixOS/nixpkgs/pull/272614
* https://github.com/NixOS/nixpkgs/pull/271362
* https://github.com/NixOS/nixpkgs/pull/271241
* https://github.com/NixOS/nixpkgs/pull/262351
* https://github.com/NixOS/nixpkgs/pull/222766
* https://github.com/NixOS/nixpkgs/pull/212422
* https://github.com/NixOS/nixpkgs/pull/212002
* https://github.com/NixOS/nixpkgs/pull/176278
* https://github.com/NixOS/nixpkgs/pull/144825 **- with script [here](https://github.com/NixOS/nixpkgs/pull/347454)**
* https://github.com/NixOS/nixpkgs/pull/105101
* https://github.com/NixOS/nixpkgs/pull/69479

Other chores:

* https://github.com/NixOS/nixpkgs/pull/363585

Feel free to ping me for review :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346453
