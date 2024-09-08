From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiftags: add CVE-2023-50671 & CVE-2024-42851 to knownVulnerabilities
Date: Sun, 08 Sep 2024 18:13:19 +0000
Message-ID: <340568.patch.5d6cbed56a2b@nixpkgs.nixlore.dev>
In-Reply-To: <340568@nixpkgs.nixlore.dev>
References: <340568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340568/commits/5d6cbed56a2b046d247ad145d2f6be0c86d741e0
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/exiftags/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/graphics/exiftags/default.nix b/pkgs/tools/graphics/exiftags/default.nix
index 971722ea9f3f..5bd736911c73 100644
--- a/pkgs/tools/graphics/exiftags/default.nix
+++ b/pkgs/tools/graphics/exiftags/default.nix
@@ -23,5 +23,9 @@ stdenv.mkDerivation rec {
     license = lib.licenses.free;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    knownVulnerabilities = [
+      "CVE-2023-50671"
+      "CVE-2024-42851"
+    ];
   };
 }
