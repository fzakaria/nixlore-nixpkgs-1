From: "myamusashi" <jinxprogilang666@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.4 -> 2.5
Date: Mon, 10 Feb 2025 10:06:39 +0000
Message-ID: <380855.patch.63009dea928a@nixpkgs.nixlore.dev>
In-Reply-To: <380855@nixpkgs.nixlore.dev>
References: <380855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380855/commits/63009dea928a2e4909954d3d2a9e22dd32024961
X-GitHub-Login: myamusashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 8fcabc574485..8d3b0018582f 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "waypaper";
-  version = "2.4";
+  version = "2.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anufrievroman";
     repo = "waypaper";
     tag = version;
-    hash = "sha256-bNh8WWSLgCV8PLFvDn/+AEcNOazxMEKEYv7n+L9ABTA=";
+    hash = "sha256-g1heJUBVJzRZXcNQCwRcqp6cTUaroKVpcTjG0KldlxU=";
   };
 
   nativeBuildInputs = [
@@ -29,7 +29,6 @@ python3.pkgs.buildPythonApplication rec {
   dependencies = [
     python3.pkgs.pygobject3
     python3.pkgs.platformdirs
-    python3.pkgs.importlib-metadata
     python3.pkgs.pillow
     python3.pkgs.imageio
     python3.pkgs.imageio-ffmpeg
