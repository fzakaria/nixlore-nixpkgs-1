From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Relicense yarn2nix under MIT
Date: Tue, 13 Aug 2024 12:38:44 +0000
Message-ID: <334374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334374
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I’m sorry to bother you with a ping. We realized that [we’ve been vendoring GPLv3 code in Nixpkgs for years](https://github.com/NixOS/nixpkgs/issues/334267) in the form of `yarn2nix-moretea`. All of our Nix expressions are meant to be MIT‐licensed, so this is a big problem, especially as packages using `mkYarnPackage`/`mkYarnModules` may count as derivative works, potentially jeopardizing the licence status of Nixpkgs as a whole.

We would therefore like to get permission from all contributors to this code to relicense their changes under the MIT license used for Nixpkgs. If you have any questions or concerns about this, please ask them in https://github.com/NixOS/nixpkgs/issues/334267 so that this issue can purely be for tracking the sign‐offs we’ve received.

**To agree to the relicensing, please reply to this issue with the following verbatim text:**

> I agree to license all of my past contributions to https://github.com/mayflower/yarn2nix-moretea, https://github.com/nix-community/yarn2nix, and the pkgs/development/tools/yarn2nix-moretea directory of https://github.com/NixOS/nixpkgs under the MIT license used by Nixpkgs.

* [x] @moretea
* [x] @zimbatm
* [x] @manveru
* [x] @nicknovitski
* [x] @nightkr
* [x] @petabyteboy (confirmed via email)
* [x] @albertov
* [x] @phryneas
* [x] @Lassulus
* [x] @adrian-gierakowski 
* [x] @thatsmydoing
* [x] @chekoopa
* [x] @fmnxl
* [x] @chpatrick
* [x] @lheckemann
* [x] @nh2
* [x] @dasJ
* [x] @srghma
* [x] @sbjorn
* [x] @betaboon
* [x] @yurrriq
* [x] @johnchildren
* [x] @dywedir
* [x] @frontsideair
* [x] @pedropombeiro
* [x] @philiptaron
* [x] @JulienMalka
* [x] @SuperSandro2000
* [x] @GuillaumeDesforges
* [x] @Smona
* [x] @ncfavier
* [x] @sumnerevans
* [x] @roberth
* [x] @purefn
* [x] @tbaggaley
* [x] @jtojnar
* [x] @AmineChikhaoui
* [x] @ShamrockLee
* [x] @yu-re-ka
* [x] @Ma27
* [x] @Stunkymonkey
* [ ] @gebner
* [x] @egasimus
* [x] @infinisil
* [ ] @volth (GitHub account is gone, although as this was just a treewide `rec` removal with no other changes it’s unlikely to be copyrightable)
* [x] @WilliButz

Authors of unmerged pull requests in the old repository (just in case we ever take code from them):

* [x] @michaelpj
* [x] @thefloweringash
* [ ] @chawki008
* [x] @Akii
* [ ] @eqyiel
* [x] @jluttine
* [x] @chrismwendt
* [x] @coltfred

(I have not checked for unmerged PRs to this part of Nixpkgs yet because it’s a pain.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334374
