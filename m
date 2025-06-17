From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python312Packages.torchaudio: add GaetanLepage to maintainers
Date: Tue, 17 Jun 2025 11:54:29 +0000
Message-ID: <417514.patch.7d2e954be0e0@nixpkgs.nixlore.dev>
In-Reply-To: <417514@nixpkgs.nixlore.dev>
References: <417514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417514/commits/7d2e954be0e00fe03ef6d9dda627af7e1d4c5c84
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b16d4aafb7334bbf2634b0aaaaf0d59976b89f8f)
---
 pkgs/development/python-modules/torchaudio/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 62e2a881e5e6..b68d1e982e2a 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -162,6 +162,9 @@ buildPythonPackage rec {
     platforms =
       lib.platforms.linux
       ++ lib.optionals (!cudaSupport && !rocmSupport) lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ junjihashimoto ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      junjihashimoto
+    ];
   };
 }
