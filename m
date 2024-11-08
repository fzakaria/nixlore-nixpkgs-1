From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "haskellPackages: update stackage and hackage"
Date: Fri, 08 Nov 2024 17:37:12 +0000
Message-ID: <354547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354547
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#351154

Let's move the merge to `staging-next` to make it somewhat easier on the infra.  This has been discussed a bit in #staging chat.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354547
base-commit: 8991dc8e9dc52974d9cdf73ebd89e1f12ccb1eda
