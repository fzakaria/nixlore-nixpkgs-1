From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiftags: add CVE-2023-50671 & CVE-2024-42851 to knownVulnerabilities
Date: Mon, 09 Sep 2024 06:20:09 +0000
Message-ID: <340686.patch.ba128c94d70e@nixpkgs.nixlore.dev>
In-Reply-To: <340686@nixpkgs.nixlore.dev>
References: <340686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340686/commits/ba128c94d70e52fa2ba4cedad9fc49d4af5600b2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d6cbed56a2b046d247ad145d2f6be0c86d741e0)
---
 pkgs/tools/graphics/exiftags/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/graphics/exiftags/default.nix b/pkgs/tools/graphics/exiftags/default.nix
index 6823f6bc20eb..19ed0e781f58 100644
--- a/pkgs/tools/graphics/exiftags/default.nix
+++ b/pkgs/tools/graphics/exiftags/default.nix
@@ -23,5 +23,9 @@ stdenv.mkDerivation rec {
     license = lib.licenses.free;
     maintainers = with lib.maintainers; [viric];
     platforms = with lib.platforms; unix;
+    knownVulnerabilities = [
+      "CVE-2023-50671"
+      "CVE-2024-42851"
+    ];
   };
 }
