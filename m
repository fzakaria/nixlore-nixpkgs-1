From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wget2: 2.1.0 -> 2.2.0
Date: Fri, 11 Apr 2025 05:13:44 +0000
Message-ID: <397868.patch.9e100b6593e2@nixpkgs.nixlore.dev>
In-Reply-To: <397868@nixpkgs.nixlore.dev>
References: <397868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397868/commits/9e100b6593e2700a3079b2db2e0252cccaac9d67
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/gnuwget/wget2/-/compare/v2.1.0...v2.2.0

There is no GitLab release for this version,
However announced in GNU mailing list.
https://lists.gnu.org/archive/html/info-gnu/2024-11/msg00004.html
---
 pkgs/by-name/wg/wget2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wg/wget2/package.nix b/pkgs/by-name/wg/wget2/package.nix
index c99b96b76424..5aa132e5ceba 100644
--- a/pkgs/by-name/wg/wget2/package.nix
+++ b/pkgs/by-name/wg/wget2/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation rec {
   pname = "wget2";
-  version = "2.1.0";
+  version = "2.2.0";
 
   outputs = [
     "out"
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     owner = "gnuwget";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-+xw1nQMBs0m9RlunyrAYaSDPnLY1yRX8zt8hKOMXQT8=";
+    hash = "sha256-0tOoStZHr5opehFmuQdFRPYvOv8IMrDTBNFtoweY3VM=";
   };
 
   # wget2_noinstall contains forbidden reference to /build/
