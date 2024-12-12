From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: Fix gnome-circle shortName
Date: Thu, 12 Dec 2024 10:32:08 +0000
Message-ID: <364542.patch.c4f05d1e2ba9@nixpkgs.nixlore.dev>
In-Reply-To: <364542@nixpkgs.nixlore.dev>
References: <364542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364542/commits/c4f05d1e2ba9a14b0c0531b2c5873b4905b9352b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/GrahamcOfBorg/967ae795a807223c675824e895b2d988
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1c7942b10142..51911841fa4c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -459,7 +459,7 @@ with lib.maintainers;
       getchoo
     ];
     scope = "Maintain GNOME Circle applications.";
-    shortname = "GNOME Circle";
+    shortName = "GNOME Circle";
   };
 
   graalvm-ce = {
