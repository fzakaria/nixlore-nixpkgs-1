From: "Joachim Ernst" <155722885+helsinki-Jo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kerberos/heimdal: use jdk_headless in nativeCheckInputs (#329158)
Date: Tue, 23 Jul 2024 12:28:30 +0000
Message-ID: <329395.patch.3274741b4d58@nixpkgs.nixlore.dev>
In-Reply-To: <329395@nixpkgs.nixlore.dev>
References: <329395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329395/commits/3274741b4d584ea3d136875370583a5728b51696
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9e9e91587171c2e110cd454b556265a0dc24022)
---
 pkgs/development/libraries/kerberos/heimdal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
index ff211b6b9c34..4ff44a837454 100644
--- a/pkgs/development/libraries/kerberos/heimdal.nix
+++ b/pkgs/development/libraries/kerberos/heimdal.nix
@@ -26,7 +26,7 @@
 , SystemConfiguration
 
 , curl
-, jdk
+, jdk_headless
 , unzip
 , which
 
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
   doCheck = true;
   nativeCheckInputs = [
     curl
-    jdk
+    jdk_headless
     unzip
     which
   ];
