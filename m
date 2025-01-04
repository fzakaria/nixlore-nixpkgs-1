From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xarcan: add mesa to buildInputs
Date: Sat, 04 Jan 2025 16:52:58 +0000
Message-ID: <370901.patch.01415995170a@nixpkgs.nixlore.dev>
In-Reply-To: <370901@nixpkgs.nixlore.dev>
References: <370901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370901/commits/01415995170ae9b8ba3d3a23307c05cc5d5e25ae
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xarcan/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index f75a86e6707f..cabe1dffadae 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -21,6 +21,7 @@
   libxkbfile,
   libxshmfence,
   libgbm,
+  mesa,
   meson,
   nettle,
   ninja,
@@ -75,6 +76,7 @@ stdenv.mkDerivation (finalPackages: {
     libxkbfile
     libxshmfence
     libgbm
+    mesa
     nettle
     openssl
     pixman
