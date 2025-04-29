From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2pro: 0-unstable-2025-04-18 -> 0-unstable-2025-04-27
Date: Tue, 29 Apr 2025 23:31:44 +0000
Message-ID: <402935.patch.30335ce69b16@nixpkgs.nixlore.dev>
In-Reply-To: <402935@nixpkgs.nixlore.dev>
References: <402935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402935/commits/30335ce69b16719a2238d007e7b7ce34877348d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2pro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2pro/package.nix b/pkgs/by-name/q2/q2pro/package.nix
index b4cc6047b1b7..876f86337c99 100644
--- a/pkgs/by-name/q2/q2pro/package.nix
+++ b/pkgs/by-name/q2/q2pro/package.nix
@@ -32,18 +32,18 @@
 
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "q2pro";
-  version = "0-unstable-2025-04-18";
+  version = "0-unstable-2025-04-27";
 
   src = fetchFromGitHub {
     owner = "skullernet";
     repo = "q2pro";
-    rev = "1cc95be8bb967f4274e54a6d7251e4cd7f5ed9c1";
-    hash = "sha256-7dsFzCnWiVNioyRIW0KjicfgGTxjozicUpDJG5jGvB0=";
+    rev = "9d3b9d1628a0fcd17eb1cf8bb65cff6d917c9a25";
+    hash = "sha256-MyEAoBEASfB4MQdVTu6O8YcZCUWtuIijN34dpwsELPs=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "3782"; # git rev-list --count ${src.rev}
-  SOURCE_DATE_EPOCH = "1744997502"; # git show -s --format=%ct ${src.rev}
+  revCount = "3812"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1745703870"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs =
     [
