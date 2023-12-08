From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] emilua: 0.4.3 -> 0.5.1
Date: Fri, 08 Dec 2023 12:42:08 +0000
Message-ID: <272898.patch.7ad8a92b74b7@nixpkgs.nixlore.dev>
In-Reply-To: <272898@nixpkgs.nixlore.dev>
References: <272898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272898/commits/7ad8a92b74b7a3817e32217d408ada8f82ddfcc6
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index 78e7537b4eeb..341888f6cda7 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
   };
 
   mesonFlags = [
-    (lib.mesonOption "version_suffix" "-nixpkgs1")  
+    (lib.mesonOption "version_suffix" "-nixpkgs1")
     (lib.mesonBool "enable_http" true)
     (lib.mesonBool "enable_file_io" true)
     (lib.mesonBool "enable_io_uring" true)
