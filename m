From: "ThePuzzlemaker" <tpzker@thepuzzlemaker.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add itf-ffl
Date: Wed, 31 Jul 2024 09:04:51 +0000
Message-ID: <331231.patch.19884e969241@nixpkgs.nixlore.dev>
In-Reply-To: <331231@nixpkgs.nixlore.dev>
References: <331231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331231/commits/19884e9692412bc69e59a03c2f5ace1453837123
X-GitHub-Login: ThePuzzlemaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`itf-ffl` is the Indian Type Foundry's free font license. The usage of
"free" in the name refers to "costing nothing", not "free software";
careful analysis of the license shows that it is not redistributable
(I am not *entirely* sure about this, but it's better to err on the
side of caution)
---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 16d0a7df101f..f2b6853c4a1b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -714,6 +714,13 @@ lib.mapAttrs mkLicense ({
     fullName = "ISC License";
   };
 
+  itf-ffl = {
+    fullName = "ITF Free Font License";
+    url = "https://fontshare.com/licenses/itf-ffl";
+    free = false;
+    redistributable = false;
+  };
+
   # Proprietary binaries; free to redistribute without modification.
   databricks = {
     fullName = "Databricks Proprietary License";
