From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: cosmic: init
Date: Mon, 07 Apr 2025 03:51:32 +0000
Message-ID: <396719.patch.bd73db9d0a32@nixpkgs.nixlore.dev>
In-Reply-To: <396719@nixpkgs.nixlore.dev>
References: <396719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396719/commits/bd73db9d0a32bf8a7d3dc92a935c83fb0b1589c7
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index dc142826055b..5acd5be85586 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -216,6 +216,24 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  cosmic = {
+    members = [
+      a-kenji
+      ahoneybun
+      drakon64
+      griffi-gh
+      HeitorAugustoLN
+      nyabinary
+      pandapip1
+      qyliss
+      thefossguy
+    ];
+    githubTeams = [ "cosmic" ];
+    shortName = "cosmic";
+    scope = "Maintain the COSMIC DE and related packages.";
+    enableFeatureFreezePing = true;
+  };
+
   cuda = {
     members = [
       connorbaker
