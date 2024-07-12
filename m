From: "Jan Pluskal" <jan.pluskal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neo4j: comment out default neo4j.conf settings
Date: Fri, 12 Jul 2024 14:45:48 +0000
Message-ID: <326573.patch.dda5319bf1f0@nixpkgs.nixlore.dev>
In-Reply-To: <326573@nixpkgs.nixlore.dev>
References: <326573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326573/commits/dda5319bf1f00074443ba2fd17a4a50460db03a6
X-GitHub-Login: pluskal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index c3f1872e0822..27e9c49a752a 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -76,18 +76,18 @@ let
     ${concatStringsSep "\n" sslPolicies}
 
     # Default retention policy from neo4j.conf
-    db.tx_log.rotation.retention_policy=1 days
+    #db.tx_log.rotation.retention_policy=1 days
 
     # Default JVM parameters from neo4j.conf
-    server.jvm.additional=-XX:+UseG1GC
-    server.jvm.additional=-XX:-OmitStackTraceInFastThrow
-    server.jvm.additional=-XX:+AlwaysPreTouch
-    server.jvm.additional=-XX:+UnlockExperimentalVMOptions
-    server.jvm.additional=-XX:+TrustFinalNonStaticFields
-    server.jvm.additional=-XX:+DisableExplicitGC
-    server.jvm.additional=-Djdk.tls.ephemeralDHKeySize=2048
-    server.jvm.additional=-Djdk.tls.rejectClientInitiatedRenegotiation=true
-    server.jvm.additional=-Dunsupported.dbms.udc.source=tarball
+    #server.jvm.additional=-XX:+UseG1GC
+    #server.jvm.additional=-XX:-OmitStackTraceInFastThrow
+    #server.jvm.additional=-XX:+AlwaysPreTouch
+    #server.jvm.additional=-XX:+UnlockExperimentalVMOptions
+    #server.jvm.additional=-XX:+TrustFinalNonStaticFields
+    #server.jvm.additional=-XX:+DisableExplicitGC
+    #server.jvm.additional=-Djdk.tls.ephemeralDHKeySize=2048
+    #server.jvm.additional=-Djdk.tls.rejectClientInitiatedRenegotiation=true
+    #server.jvm.additional=-Dunsupported.dbms.udc.source=tarball
 
     #server.memory.off_heap.transaction_max_size=12000m
     #server.memory.heap.max_size=12000m
