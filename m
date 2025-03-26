From: "Jean Lucas" <jean@4ray.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deskflow: add flacks as maintainer
Date: Wed, 26 Mar 2025 14:26:25 +0000
Message-ID: <393400.patch.99a60d21b4e3@nixpkgs.nixlore.dev>
In-Reply-To: <393400@nixpkgs.nixlore.dev>
References: <393400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393400/commits/99a60d21b4e37a90242ad26c5f60255e3f278fc6
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskflow/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index 6d90b1e8b126..d83cea8ab574 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/deskflow/deskflow";
     description = "Share one mouse and keyboard between multiple computers on Windows, macOS and Linux";
     mainProgram = "deskflow";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ flacks ];
     license = with lib; [
       licenses.gpl2Plus
       licenses.openssl
