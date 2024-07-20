From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] h2: 2.2.224 -> 2.3.230
Date: Sat, 20 Jul 2024 08:44:03 +0000
Message-ID: <328617.patch.9cfb067dff0d@nixpkgs.nixlore.dev>
In-Reply-To: <328617@nixpkgs.nixlore.dev>
References: <328617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328617/commits/9cfb067dff0dbc8b05e8678c9fc93c21ea0d6d27
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/h2database/h2database/releases/tag/version-2.3.230
https://github.com/h2database/h2database/compare/version-2.2.224...version-2.3.230
---
 pkgs/servers/h2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
index a083075711b8..4574a47e3096 100644
--- a/pkgs/servers/h2/default.nix
+++ b/pkgs/servers/h2/default.nix
@@ -2,7 +2,7 @@
 
 maven.buildMavenPackage rec {
   pname = "h2";
-  version = "2.2.224";
+  version = "2.3.230";
 
   outputs = [ "out" "doc" ];
 
@@ -10,11 +10,11 @@ maven.buildMavenPackage rec {
     owner = "h2database";
     repo = "h2database";
     rev = "refs/tags/version-${version}";
-    hash = "sha256-pS9jSiuInA0eULPOZK5cjwr9y5KDVY51blhZ9vs4z+g=";
+    hash = "sha256-zF33xqsTIXSdOSqBeX/uuEdi36btn6gS/fmbxcgsSpg=";
   };
 
   mvnParameters = "-f h2/pom.xml";
-  mvnHash = "sha256-kWRwaHb9+O07/jq8tgQnYpJa6zFsAMBCEnhT7HNKM4s=";
+  mvnHash = "sha256-ue1X0fswi3C9uqJ/cVCf/qd2XStMve1k1qA+IsREOGk=";
 
   nativeBuildInputs = [ makeWrapper ];
 
