From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tomcat10: 10.1.28 -> 10.1.29
Date: Thu, 12 Sep 2024 20:21:17 +0000
Message-ID: <341440.patch.e7354e83da07@nixpkgs.nixlore.dev>
In-Reply-To: <341440@nixpkgs.nixlore.dev>
References: <341440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341440/commits/e7354e83da0752096a84fe8c54497f24071b8209
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apache/tomcat/compare/10.1.28...10.1.29
https://tomcat.apache.org/tomcat-10.1-doc/changelog.html#Tomcat_10.1.29_(schultz)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 94b742e115d7..fee5d15e112e 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -64,7 +64,7 @@ in
   };
 
   tomcat10 = common {
-    version = "10.1.28";
-    hash = "sha256-89N3d9Pqv4TwQ9ljTQj6Qzfw2B75ADzo/H4c8Uc7hdo=";
+    version = "10.1.29";
+    hash = "sha256-k9klJ9Rn//CU1F2xyrvhos77kpeXeaRPKlDQU7QVXOM=";
   };
 }
