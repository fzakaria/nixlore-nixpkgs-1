From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: cosmic-utils: init
Date: Fri, 23 May 2025 19:43:49 +0000
Message-ID: <410283.patch.702ce79b98b8@nixpkgs.nixlore.dev>
In-Reply-To: <410283@nixpkgs.nixlore.dev>
References: <410283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410283/commits/702ce79b98b88a3c63e87c40a13340597d7efb80
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3ac3b6fe6e19..9715af7f576e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -244,6 +244,16 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  cosmic-utils = {
+    members = [
+      HeitorAugustoLN
+      GaetanLepage
+      pluiedev
+    ];
+    shortName = "cosmic-utils";
+    scope = "Maintain third-party COSMIC DE applications from cosmic-utils organization";
+  };
+
   cuda = {
     members = [
       connorbaker
