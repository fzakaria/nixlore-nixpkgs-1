From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adminer-pematon: 4.12 -> 4.13
Date: Sun, 26 Jan 2025 22:10:59 +0000
Message-ID: <377142.patch.a2ac1ffdd3ca@nixpkgs.nixlore.dev>
In-Reply-To: <377142@nixpkgs.nixlore.dev>
References: <377142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377142/commits/a2ac1ffdd3ca3d3d8347eee0faa838d69c26adcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adminer-pematon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adminer-pematon/package.nix b/pkgs/by-name/ad/adminer-pematon/package.nix
index 2529fc4cf338..7238bfbf3b55 100644
--- a/pkgs/by-name/ad/adminer-pematon/package.nix
+++ b/pkgs/by-name/ad/adminer-pematon/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminer-pematon";
-  version = "4.12";
+  version = "4.13";
 
   src = fetchFromGitHub {
     owner = "pematon";
     repo = "adminer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ExCHEsZ+VFmrom3632/1OOjb3zbZgiaZJDapBkBGUnQ=";
+    hash = "sha256-7kSQl4Ch9S+680FZBsO6ynsyF1GCkT8BPpBONmeJF9U=";
   };
 
   nativeBuildInputs = [
