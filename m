From: =?utf-8?b?S3Jpc3RvZmZlciBLLiBGw7hsbGVzZGFs?= <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: Update databricks metadata
Date: Wed, 07 Aug 2024 08:37:48 +0000
Message-ID: <332946.patch.1bce2914b3a8@nixpkgs.nixlore.dev>
In-Reply-To: <332946@nixpkgs.nixlore.dev>
References: <332946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332946/commits/1bce2914b3a814febcf9089fe88cfa11203709a1
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to offical Databricks License URL
---
 lib/licenses.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ff68d1486437..11275486c29c 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -715,10 +715,9 @@ lib.mapAttrs mkLicense ({
     fullName = "ISC License";
   };
 
-  # Proprietary binaries; free to redistribute without modification.
   databricks = {
-    fullName = "Databricks Proprietary License";
-    url = "https://pypi.org/project/databricks-connect";
+    fullName = "Databricks License";
+    url = "https://www.databricks.com/legal/db-license";
     free = false;
   };
 
