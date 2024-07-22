From: "e-renna" <ann3r@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] owncloud-client-nautilus: refactor
Date: Mon, 22 Jul 2024 17:54:56 +0000
Message-ID: <329209.patch.ae2beb8c3016@nixpkgs.nixlore.dev>
In-Reply-To: <329209@nixpkgs.nixlore.dev>
References: <329209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329209/commits/ae2beb8c3016e36f2252f453c1c8c487fb6698a6
X-GitHub-Login: 4nner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owncloud-client-nautilus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
index 3971ab03130c..4689482cfe24 100644
--- a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
+++ b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
@@ -28,4 +28,4 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/owncloud/client-desktop-shell-integration-nautilus";
     platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
