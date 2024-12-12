From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo-lts: 7.0.11 -> 7.0.12
Date: Thu, 12 Dec 2024 23:25:54 +0000
Message-ID: <364750.patch.c2f3de78967f@nixpkgs.nixlore.dev>
In-Reply-To: <364750@nixpkgs.nixlore.dev>
References: <364750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364750/commits/c2f3de78967f2027affc2034546830c839685779
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v7.0.12

https://codeberg.org/forgejo/forgejo/src/commit/403a81bdb50db190fb1374396d4768d753e0f3cd/release-notes-published/7.0.12.md

diff: https://codeberg.org/forgejo/forgejo/compare/v7.0.11...v7.0.12
(cherry picked from commit caf56210da6f269ca2b2755f69ccd9c822a137be)
---
 pkgs/by-name/fo/forgejo/lts.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index f28268a89166..19c62f388986 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "7.0.11";
-  hash = "sha256-l2HuTwUu/hl86qsIw0F1AI3gYDy/WOZvg7kDP7dYHLE=";
+  version = "7.0.12";
+  hash = "sha256-8rX/w4EqZwbs1xaHEkwN02+PQQD7e9VAXVrCqYwm3o0=";
   npmDepsHash = "sha256-suPR7qcxXuK8AJfk47EcQRWtSo5V3jad4Ci122lbBR0=";
-  vendorHash = "sha256-hfbNyCQMQzDzJxFc2MPAR4+v/qNcnORiQNbwbbIA4Nw=";
+  vendorHash = "sha256-seC8HzndQ10LecU+ii3kCO3ZZeCc3lqAujWbMKwNbpI=";
   lts = true;
   nixUpdateExtraArgs = [
     "--version-regex"
