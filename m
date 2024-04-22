From: "Julien Goux" <hi@jgoux.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] infisical: create infisical team
Date: Mon, 22 Apr 2024 07:05:55 +0000
Message-ID: <305931.patch.6284c8aac12a@nixpkgs.nixlore.dev>
In-Reply-To: <305931@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931/commits/6284c8aac12a5e11bcf377c45886ac144963abdf
X-GitHub-Login: jgoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 412cafb627d6..ce19130170c2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -467,6 +467,14 @@ with lib.maintainers; {
     shortName = "Home Assistant";
   };
 
+  infisical = {
+    members = [
+      akhilmhdh
+    ];
+    scope = "Maintain Infisical.";
+    shortName = "Infisical";
+  };
+
   iog = {
     members = [
       cleverca22
