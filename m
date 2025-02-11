From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stack-client: fix trailing whitespace
Date: Tue, 11 Feb 2025 20:28:10 +0000
Message-ID: <381270.patch.fb204996ebb1@nixpkgs.nixlore.dev>
In-Reply-To: <381270@nixpkgs.nixlore.dev>
References: <381270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381270/commits/fb204996ebb1e2c779b6c406265cfdafe9b2755f
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/stack-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/stack-client/default.nix b/pkgs/applications/networking/stack-client/default.nix
index 38dc2f48b023..8261dd267449 100644
--- a/pkgs/applications/networking/stack-client/default.nix
+++ b/pkgs/applications/networking/stack-client/default.nix
@@ -57,8 +57,8 @@ in stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Stack Client Application - A secure cloud storage solution";
     longDescription = ''
-      Stack Client is a desktop application that provides secure cloud storage and file 
-      synchronization services by TransIP. It offers a robust set of features for both 
+      Stack Client is a desktop application that provides secure cloud storage and file
+      synchronization services by TransIP. It offers a robust set of features for both
       personal and business users:
 
       Features:
