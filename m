From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstudxml: 1.1.0-b.10+2 -> 1.1.0
Date: Wed, 15 Jan 2025 07:47:02 +0000
Message-ID: <373953.patch.72a295a94968@nixpkgs.nixlore.dev>
In-Reply-To: <373953@nixpkgs.nixlore.dev>
References: <373953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373953/commits/72a295a949686b3a41bc963e956c61d40d676456
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstudxml/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libstudxml/package.nix b/pkgs/by-name/li/libstudxml/package.nix
index ceaf052eee70..7cba6de407cd 100644
--- a/pkgs/by-name/li/libstudxml/package.nix
+++ b/pkgs/by-name/li/libstudxml/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libstudxml";
-  version = "1.1.0-b.10+2";
+  version = "1.1.0";
 
   src = fetchgit {
     url = "https://git.codesynthesis.com/libstudxml/libstudxml.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-OsjMhQ3u/wLhOay7qg9sQMEhnAOdrO30dsKQ8aDWUOo=";
+    hash = "sha256-WMqO03ShZ5h3gqe3VQmdxE6JT4799kfdDbsqHVBzReI=";
   };
 
   outputs = [
@@ -21,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [ build2 ];
 
   # lib files are not marked as executable by default
