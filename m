From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] ethercat: use real version number in changelog link
Date: Tue, 09 Apr 2024 22:49:07 +0000
Message-ID: <302959.patch.b2a4c30a695f@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/b2a4c30a695f671775395b2786e66b754e2ceb68
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethercat/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
index 06560e1f4a65..41d22d3b36c6 100644
--- a/pkgs/by-name/et/ethercat/common.nix
+++ b/pkgs/by-name/et/ethercat/common.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "IgH EtherCAT Master for Linux";
     homepage = "https://etherlab.org/ethercat";
-    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/1.6-devel/NEWS";
+    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl2Plus;
     maintainers = [ lib.maintainers.stv0g ];
     platforms = lib.platforms.linux;
