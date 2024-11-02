From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slweb: 0.10.1 -> 0.10.2
Date: Sat, 02 Nov 2024 23:02:24 +0000
Message-ID: <353241.patch.4c788162b1c4@nixpkgs.nixlore.dev>
In-Reply-To: <353241@nixpkgs.nixlore.dev>
References: <353241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353241/commits/4c788162b1c4e755adf59c5cc27918d822b4c3de
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slweb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slweb/package.nix b/pkgs/by-name/sl/slweb/package.nix
index ceabcd001d1b..337d8a8e454d 100644
--- a/pkgs/by-name/sl/slweb/package.nix
+++ b/pkgs/by-name/sl/slweb/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slweb";
-  version = "0.10.1";
+  version = "0.10.2";
 
   src = fetchFromSourcehut {
     owner = "~strahinja";
     repo = "slweb";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-AJg8qgbNUKizU0uyTnq9EviIXOUuaGvQowLAyTWhGTY=";
+    hash = "sha256-TS87rFmK6IZbyj+11Oi/lHepa3MDebYILVLLLAgNEdc=";
   };
 
   postPatch = ''
