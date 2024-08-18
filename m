From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adif-multitool: 0.1.12-rc1 -> 0.1.15
Date: Sun, 18 Aug 2024 12:28:32 +0000
Message-ID: <335594.patch.c42b3ab73632@nixpkgs.nixlore.dev>
In-Reply-To: <335594@nixpkgs.nixlore.dev>
References: <335594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335594/commits/c42b3ab736328706909b96eb1ae04020168c3b15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adif-multitool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adif-multitool/package.nix b/pkgs/by-name/ad/adif-multitool/package.nix
index 4bce50660d57..8dc0f816513b 100644
--- a/pkgs/by-name/ad/adif-multitool/package.nix
+++ b/pkgs/by-name/ad/adif-multitool/package.nix
@@ -4,15 +4,15 @@
 }:
 buildGoModule rec {
   pname = "adif-multitool";
-  version = "0.1.12-rc1";
+  version = "0.1.15";
 
-  vendorHash = "sha256-h7Gr8qRz6K0xCvR8tGWTeEkwgMQOTZnbEEsda4aJpbc=";
+  vendorHash = "sha256-oyFL021J/cU+N+mQ6kW3vju39P/uGM6U58uqE9sxIOE=";
 
   src = fetchFromGitHub {
     owner = "flwyd";
     repo = "adif-multitool";
     rev = "v${version}";
-    hash = "sha256-R0Hu/yWiLUpH9qkVQuJw4bRvDeISjg67rZJLeUBPBbM=";
+    hash = "sha256-zfJTEmjTomd2T/TkdNYZgIJBwx0PaByEkN/E2kgKHes=";
   };
 
   meta = with lib; {
