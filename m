From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.taffybar: jailbreak
Date: Sat, 03 Feb 2024 05:16:33 +0000
Message-ID: <285955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285955
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is for merging into `haskell-updates` (#279413), cc @sternenseemann.
 
Adding a `doJailbreak` in case a Hackage revision of `taffybar.cabal` doesn't arrive in time for merging of the haskell-updates branch. Upstream PR is taffybar/taffybar#572.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285955
base-commit: f7af6d355f1b107950c205c324095365fdc16b68
