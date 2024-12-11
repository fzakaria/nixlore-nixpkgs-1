From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marksman: 2024-11-20 -> 2024-12-04
Date: Wed, 11 Dec 2024 23:57:26 +0000
Message-ID: <364396.patch.36c9793f008a@nixpkgs.nixlore.dev>
In-Reply-To: <364396@nixpkgs.nixlore.dev>
References: <364396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364396/commits/36c9793f008ad3c7cce637dd861133eeba75f8ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/marksman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
index 6a771c63adfd..4510892b2f83 100644
--- a/pkgs/development/tools/marksman/default.nix
+++ b/pkgs/development/tools/marksman/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "marksman";
-  version = "2024-11-20";
+  version = "2024-12-04";
 
   src = fetchFromGitHub {
     owner = "artempyanykh";
     repo = "marksman";
     rev = version;
-    sha256 = "sha256-gQ/CncjGBR4cAVRko+u3Zv6QTg8AxmV+9+WbAcp+qX4=";
+    sha256 = "sha256-0GpEspf6CuswWCjFdzQ+T3GXFKclL7GLmx9HeO4hdA8=";
   };
 
   projectFile = "Marksman/Marksman.fsproj";
