From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.6.0-unstable-2025-03-07 -> 0.6.0-unstable-2025-03-10
Date: Mon, 10 Mar 2025 19:59:28 +0000
Message-ID: <388797.patch.b95dd9da9030@nixpkgs.nixlore.dev>
In-Reply-To: <388797@nixpkgs.nixlore.dev>
References: <388797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388797/commits/b95dd9da90309705b8a32f849b80fad1cca16620
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index 98a9f313817d..1f17652503f2 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.6.0-unstable-2025-03-07";
+  version = "0.6.0-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "6b3746f3a688cd4c7c2acfbbe8238ebd97235d37";
-    hash = "sha256-j5gIrSmQsc7nbDJ0OeFPpauHBOCADFykN0RMjCA8P8A=";
+    rev = "ba1eb298dec48f88431068390232e3978ae07bda";
+    hash = "sha256-LUo8IOwjlnk3jUeEAbGVmafO8XJuCGzHaZig2HAmNI0=";
     fetchSubmodules = true;
   };
 
