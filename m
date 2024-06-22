From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xpdf: replaced rejected CVE with correct CVE
Date: Sat, 22 Jun 2024 20:38:10 +0000
Message-ID: <321829.patch.6723eac7618c@nixpkgs.nixlore.dev>
In-Reply-To: <321829@nixpkgs.nixlore.dev>
References: <321829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321829/commits/6723eac7618c97e2d6f96afd27558ead82a69d98
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index d1282deae27f..e8e37c1a38b5 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
       "CVE-2019-9587: loop in PDF objects"
       "CVE-2019-9588: loop in PDF objects"
       "CVE-2019-16088: loop in PDF objects"
+      "CVE-2022-30524"
       "CVE-2022-38334"
       "CVE-2022-38928"
       "CVE-2022-41842"
@@ -88,7 +89,6 @@ stdenv.mkDerivation rec {
       "CVE-2022-45586"
       "CVE-2022-45587"
       "CVE-2023-26930"
-      "CVE-2023-26931"
       "CVE-2023-2664"
     ];
   };
