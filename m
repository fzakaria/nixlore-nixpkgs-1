From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rime-ice: 0-unstable-2024-09-16 -> 2024.09.25
Date: Thu, 19 Sep 2024 02:46:42 +0000
Message-ID: <342933.patch.4373b17a6a93@nixpkgs.nixlore.dev>
In-Reply-To: <342933@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933/commits/4373b17a6a93bd5841490dcedd69fb52a4161d37
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
index 0a40838a433a..d18a729e0346 100644
--- a/pkgs/by-name/ri/rime-ice/package.nix
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "rime-ice";
-  version = "0-unstable-2024-09-16";
+  version = "2024.09.25";
 
   src = fetchFromGitHub {
     owner = "iDvel";
     repo = "rime-ice";
-    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
-    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
+    rev = "2024.09.25";
+    hash = "sha256-R2K2LNycXqsUxXvMMq5fcQJUhDnhQMcTlvryMLeiKH0=";
   };
 
   installPhase = ''
