From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminneo: 4.17.2 -> 5.0.0
Date: Wed, 11 Jun 2025 19:07:53 +0000
Message-ID: <415922.patch.6c819f9a8d83@nixpkgs.nixlore.dev>
In-Reply-To: <415922@nixpkgs.nixlore.dev>
References: <415922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415922/commits/6c819f9a8d83d9bad39690d55fe97a4e58eb4e69
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminneo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminneo/package.nix b/pkgs/by-name/ad/adminneo/package.nix
index e770d10153e7..3847aadee6e7 100644
--- a/pkgs/by-name/ad/adminneo/package.nix
+++ b/pkgs/by-name/ad/adminneo/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminneo";
-  version = "4.17.2";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "adminneo-org";
     repo = "adminneo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-erz/kkaywkuT4k3wg8a48p2pTEqzsr3pHDrtNDtrq2I=";
+    hash = "sha256-yFm/JVHmtiTqwjXAMjLaoOrkmMSoJg29od+39vi0RLA=";
   };
 
   nativeBuildInputs = [
