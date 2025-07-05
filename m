From: "Adam Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: add eupl-v1.x-only variants
Date: Sat, 05 Jul 2025 20:23:59 +0000
Message-ID: <422788.patch.0f51c4b62d1d@nixpkgs.nixlore.dev>
In-Reply-To: <422788@nixpkgs.nixlore.dev>
References: <422788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422788/commits/0f51c4b62d1da6a0c84f33d704055651bf4ddde0
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..4841b83a19e0 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -542,11 +542,21 @@ lib.mapAttrs mkLicense (
       fullName = "European Union Public License 1.1";
     };
 
+    eupl11Only = {
+      spdxId = "EUPL-1.1";
+      fullName = "European Union Public License 1.1 only";
+    };
+
     eupl12 = {
       spdxId = "EUPL-1.2";
       fullName = "European Union Public License 1.2";
     };
 
+    eupl12Only = {
+      spdxId = "EUPL-1.2";
+      fullName = "European Union Public License 1.2 only";
+    };
+
     fdl11Only = {
       spdxId = "GFDL-1.1-only";
       fullName = "GNU Free Documentation License v1.1 only";
