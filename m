From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maintainers/team-list: apparmor: init
Date: Mon, 21 Apr 2025 01:03:27 +0000
Message-ID: <400430.patch.5bfcedeb9183@nixpkgs.nixlore.dev>
In-Reply-To: <400430@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430/commits/5bfcedeb918337e766095ab1f374a64b6195afc5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c35493850e35..61ecc339ca68 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -68,6 +68,16 @@ with lib.maintainers;
     ];
   };
 
+  apparmor = {
+    scope = "AppArmor-related modules, userspace tool packages and profiles";
+    shortName = "apparmor";
+    members = [
+      julm
+      thoughtpolice
+      grimmauld
+    ];
+  };
+
   bazel = {
     members = [
       mboes
