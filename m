From: "Antonio" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sweet-folders: unstable-2023-03-18 -> 0-unstable-2025-02-15
Date: Sat, 15 Feb 2025 11:15:58 +0000
Message-ID: <382287.patch.3f0ca40045e9@nixpkgs.nixlore.dev>
In-Reply-To: <382287@nixpkgs.nixlore.dev>
References: <382287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382287/commits/3f0ca40045e9ff0432825a3174eb949de27574d2
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweet-folders/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/sweet-folders/package.nix b/pkgs/by-name/sw/sweet-folders/package.nix
index dbbe7a949992..d33df2bd2eb3 100644
--- a/pkgs/by-name/sw/sweet-folders/package.nix
+++ b/pkgs/by-name/sw/sweet-folders/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "sweet-folders";
-  version = "unstable-2023-03-18";
+  version = "0-unstable-2025-02-15";
 
   src = fetchFromGitHub {
     owner = "EliverLara";
     repo = "Sweet-folders";
-    rev = "b2192ff1412472f036fdf9778c6b9dbcb6c044ec";
-    hash = "sha256-QexfqXH5a1IEhKBRjWSMdrEvThvLRzd4M32Xti1DCGE=";
+    rev = "40a5d36e50437901c7eaa1119bb9ae8006e2fe5c";
+    hash = "sha256-Pb3xsNKM5yGT4uAUxrCds1JSSvU/whhTJcmqiM7EW+4=";
   };
 
   installPhase = ''
