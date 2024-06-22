From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] xpdf: removed rejected CVEs
Date: Sat, 22 Jun 2024 20:38:09 +0000
Message-ID: <321829.patch.eac769ddaf13@nixpkgs.nixlore.dev>
In-Reply-To: <321829@nixpkgs.nixlore.dev>
References: <321829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321829/commits/eac769ddaf1370c56be9b87f640e339d7b46fe0e
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xpdf/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index 7116d61388e4..d1282deae27f 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -89,12 +89,6 @@ stdenv.mkDerivation rec {
       "CVE-2022-45587"
       "CVE-2023-26930"
       "CVE-2023-26931"
-      "CVE-2023-26934"
-      "CVE-2023-26935"
-      "CVE-2023-26936"
-      "CVE-2023-26937"
-      "CVE-2023-26938"
-      "CVE-2023-27655"
       "CVE-2023-2664"
     ];
   };
