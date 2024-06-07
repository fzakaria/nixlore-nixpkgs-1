From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add FSL-1.1-MIT
Date: Fri, 07 Jun 2024 21:23:09 +0000
Message-ID: <318101.patch.8e981f2094c1@nixpkgs.nixlore.dev>
In-Reply-To: <318101@nixpkgs.nixlore.dev>
References: <318101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318101/commits/8e981f2094c1081b80851d65d2d70bde4c5698d4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8dbdf27fa845..65705f4bb0b4 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -524,6 +524,13 @@ in mkLicense lset) ({
     fullName = "Unspecified free software license";
   };
 
+  fsl11Mit = {
+    fullName = "Functional Source License, Version 1.1, MIT Future License";
+    url = "https://fsl.software/FSL-1.1-MIT.template.md";
+    free = false;
+    redistributable = true;
+  };
+
   ftl = {
     spdxId = "FTL";
     fullName = "Freetype Project License";
