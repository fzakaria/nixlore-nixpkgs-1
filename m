From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogdl: 0.7.3 -> 1.0.0
Date: Sun, 28 Jan 2024 04:21:30 +0000
Message-ID: <284409.patch.aabfe556fdcb@nixpkgs.nixlore.dev>
In-Reply-To: <284409@nixpkgs.nixlore.dev>
References: <284409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284409/commits/aabfe556fdcb8baf4b26ce9ea3ec1298f5e27645
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gogdl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/gogdl/default.nix b/pkgs/games/gogdl/default.nix
index d5b3d0a5a544..d6f5d6d10ae0 100644
--- a/pkgs/games/gogdl/default.nix
+++ b/pkgs/games/gogdl/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonApplication rec {
   pname = "gogdl";
-  version = "0.7.3";
+  version = "1.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
     repo = "heroic-gogdl";
-    rev = "89d15f1593cc26f15a5f8f409bb623764c095d37";
-    hash = "sha256-EECpXGVhcwihKB8fLObVvYzFD8uh7CxYKtFiGc0Jqbk=";
+    rev = "e1c3e5b98feda53ea88f54f9aa5c614ae9424ef0";
+    hash = "sha256-MGxpWfDGchZruVmSiea5s1JQV23F9QvQLWrxPmIsBEo=";
   };
 
   disabled = pythonOlder "3.8";
