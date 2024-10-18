From: "Alexey Orlenko" <alex@aqrln.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prisma-engines: 5.21.0 -> 5.21.1
Date: Fri, 18 Oct 2024 09:55:12 +0000
Message-ID: <349498.patch.5005449a6ed0@nixpkgs.nixlore.dev>
In-Reply-To: <349498@nixpkgs.nixlore.dev>
References: <349498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349498/commits/5005449a6ed0451dbe6d976a254091445e984047
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/prisma-engines/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
index c404bed3418d..a991bce5abc4 100644
--- a/pkgs/development/tools/database/prisma-engines/default.nix
+++ b/pkgs/development/tools/database/prisma-engines/default.nix
@@ -13,13 +13,13 @@
 # function correctly.
 rustPlatform.buildRustPackage rec {
   pname = "prisma-engines";
-  version = "5.21.0";
+  version = "5.21.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma-engines";
     rev = version;
-    hash = "sha256-X5aBrnyZ/tMykJFifyY1LeR/nShBlxm9HazVE0L7RJk=";
+    hash = "sha256-zVGnAFvxBRh7YGXET8YjDI+qXay6StgG618mRfpc4kw=";
   };
 
   # Use system openssl.
