From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] tomcat10: 10.1.15 -> 10.1.16
Date: Tue, 05 Dec 2023 18:34:15 +0000
Message-ID: <272317.patch.b39af020b630@nixpkgs.nixlore.dev>
In-Reply-To: <272317@nixpkgs.nixlore.dev>
References: <272317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272317/commits/b39af020b63063e9ffa2433e4df52ec4ff89fd6b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tomcat.apache.org/tomcat-10.1-doc/changelog.html#Tomcat_10.1.16_(schultz)
(cherry picked from commit 36e481f7c83041083ad405179931109bb409217e)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 81b6ddae2e51..02353eb55a65 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -47,7 +47,7 @@ in {
 
   tomcat10 = common {
     versionMajor = "10";
-    versionMinor = "1.15";
-    sha256 = "sha256-cqQW3Dc3sC/1zoidMIGDBNw4G5bnxYvhmHz7U7K6Djg=";
+    versionMinor = "1.16";
+    sha256 = "sha256-QysLmKN3RQ8TuaR7gup9947QvPLuS3WRgrTH/cH+WEE=";
   };
 }
