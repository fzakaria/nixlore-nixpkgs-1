From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] xpdf: replaced rejected CVE with correct one
Date: Sat, 22 Jun 2024 20:38:08 +0000
Message-ID: <321829.patch.36da32aeb5db@nixpkgs.nixlore.dev>
In-Reply-To: <321829@nixpkgs.nixlore.dev>
References: <321829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321829/commits/36da32aeb5dbb783f3b01e3aefa4d28fd5360bf7
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nvd.nist.gov/vuln/detail/CVE-2023-31557
---
 pkgs/applications/misc/xpdf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/xpdf/default.nix b/pkgs/applications/misc/xpdf/default.nix
index 38b92eb77b9f..7116d61388e4 100644
--- a/pkgs/applications/misc/xpdf/default.nix
+++ b/pkgs/applications/misc/xpdf/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
       "CVE-2023-26937"
       "CVE-2023-26938"
       "CVE-2023-27655"
-      "CVE-2023-31557"
+      "CVE-2023-2664"
     ];
   };
 }
