From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] team-list: create cosmic team
Date: Wed, 25 Sep 2024 09:24:22 +0000
Message-ID: <344397.patch.b5bac2fc3ff7@nixpkgs.nixlore.dev>
In-Reply-To: <344397@nixpkgs.nixlore.dev>
References: <344397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344397/commits/b5bac2fc3ff789990d85668cc37d99a83b881100
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5081616f1395..8ade8b71e7e6 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -172,6 +172,15 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  cosmic = {
+    members = [
+      aleksana
+    ];
+    scope = "Maintain the COSMIC desktop environment.";
+    shortName = "COSMIC";
+    enableFeatureFreezePing = true;
+  };
+
   cuda = {
     members = [
       connorbaker
