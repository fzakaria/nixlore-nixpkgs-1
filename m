From: "saud" <md.saud020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepmenu: 1.4.0 -> 1.4.2
Date: Sun, 17 Nov 2024 11:16:45 +0000
Message-ID: <356693.patch.5e61693d6727@nixpkgs.nixlore.dev>
In-Reply-To: <356693@nixpkgs.nixlore.dev>
References: <356693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356693/commits/5e61693d6727632d1fd841b9c2edcc1f3181d053
X-GitHub-Login: rottencandy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepmenu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keepmenu/package.nix b/pkgs/by-name/ke/keepmenu/package.nix
index 040f2f6f61a7..076c9b55dc79 100644
--- a/pkgs/by-name/ke/keepmenu/package.nix
+++ b/pkgs/by-name/ke/keepmenu/package.nix
@@ -2,14 +2,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "keepmenu";
-  version = "1.4.0";
+  version = "1.4.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "firecat53";
     repo = "keepmenu";
     rev = version;
-    hash = "sha256-3vFg+9Nw+NhuPJbrmBahXwa13wXlBg5IMYwJ+unn88k=";
+    hash = "sha256-Kzt2RqyYvOWnbkflwTHzlnpUaruVQvdGys57DDpH9o8=";
   };
 
   nativeBuildInputs = with python3Packages; [
