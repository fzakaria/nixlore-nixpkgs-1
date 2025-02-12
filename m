From: "NixOS User" <user@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add timoteuszelle
Date: Wed, 12 Feb 2025 22:34:28 +0000
Message-ID: <381572.patch.987f027294fb@nixpkgs.nixlore.dev>
In-Reply-To: <381572@nixpkgs.nixlore.dev>
References: <381572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381572/commits/987f027294fb9e4d47a4156f4d4088e5be56f4bf
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 7 ++++++-
 pkgs/by-name/kd/kdsingleapplication/package.nix           | 5 ++++-
 pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix | 5 ++++-
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 250a4438ae66..23da9f6c4c45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25716,7 +25716,12 @@
     email = "timor.dd@googlemail.com";
     github = "timor";
     githubId = 174156;
-    name = "timor";
+    name = "Timor Kellers";
+  };
+  timoteuszelle = {
+    github = "timoteuszelle";
+    githubId = 46320568;
+    name = "Tim Zelle";
   };
   timput = {
     email = "tim@timput.com";
diff --git a/pkgs/by-name/kd/kdsingleapplication/package.nix b/pkgs/by-name/kd/kdsingleapplication/package.nix
index 37bfd3a66f32..271126eadb8e 100644
--- a/pkgs/by-name/kd/kdsingleapplication/package.nix
+++ b/pkgs/by-name/kd/kdsingleapplication/package.nix
@@ -26,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "KDAB's helper class for single-instance policy applications";
     homepage = "https://www.kdab.com/";
-    maintainers = [ lib.maintainers.hellwolf lib.maintainers.timoteuszelle ];
+    maintainers = [
+      lib.maintainers.hellwolf
+      lib.maintainers.timoteuszelle
+    ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
     changelog = "https://github.com/KDAB/KDSingleApplication/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
index 1b029f7371d9..9f0adae309f0 100644
--- a/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
+++ b/pkgs/by-name/li/libre-graph-api-cpp-qt-client/package.nix
@@ -26,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ Qt API for Libre Graph, a free API for cloud collaboration inspired by the MS Graph API";
     homepage = "https://owncloud.org";
-    maintainers = [ lib.maintainers.hellwolf lib.maintainers.timoteuszelle ];
+    maintainers = [
+      lib.maintainers.hellwolf
+      lib.maintainers.timoteuszelle
+    ];
     platforms = lib.platforms.unix;
     license = lib.licenses.asl20;
     changelog = "https://github.com/owncloud/libre-graph-api-cpp-qt-client/releases/tag/v${finalAttrs.version}";
