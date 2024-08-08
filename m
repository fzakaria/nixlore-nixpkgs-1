From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sd-mux-ctrl: update homepage
Date: Thu, 08 Aug 2024 02:45:57 +0000
Message-ID: <333140.patch.d1183e440a78@nixpkgs.nixlore.dev>
In-Reply-To: <333140@nixpkgs.nixlore.dev>
References: <333140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333140/commits/d1183e440a78f25ddc3da2ef71bd4bd5739d985b
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sd-mux-ctrl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sd-mux-ctrl/package.nix b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
index 5b88f6cf5a4b..e1121eadc855 100644
--- a/pkgs/by-name/sd/sd-mux-ctrl/package.nix
+++ b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Tool for controlling multiple sd-mux devices";
-    homepage = "https://wiki.tizen.org/SD_MUX";
+    homepage = "https://git.tizen.org/cgit/tools/testlab/sd-mux";
     license = licenses.asl20;
     maintainers =  with maintainers; [ newam sarcasticadmin ];
     platforms = platforms.unix;
