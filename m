From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libcap_ng: add grimmauld to maintainers
Date: Wed, 25 Jun 2025 18:47:04 +0000
Message-ID: <420001.patch.b22910a00618@nixpkgs.nixlore.dev>
In-Reply-To: <420001@nixpkgs.nixlore.dev>
References: <420001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420001/commits/b22910a00618bb8fc7c83677a941d01454fe414d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index efffdae63ae4..99b7547c8fcc 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -60,5 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkgConfigModules = [ "libcap-ng" ];
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ grimmauld ];
   };
 })
