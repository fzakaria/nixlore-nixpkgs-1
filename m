From: "Malte Voos" <git@mal.tc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libguestfs: enable support for appliances in qcow2 format
Date: Tue, 11 Feb 2025 16:59:29 +0000
Message-ID: <381224.patch.9576a08a28e2@nixpkgs.nixlore.dev>
In-Reply-To: <381224@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224/commits/9576a08a28e2c21b70a039378be286f2e2c3206f
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index a8285960a55a..ecbb87efc22c 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -118,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--enable-daemon"
     "--enable-install-daemon"
+    "--enable-appliance-format-auto"
     "--disable-appliance"
     "--with-distro=NixOS"
     "--with-readline"
