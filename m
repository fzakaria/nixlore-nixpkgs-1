From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] clevis: rework - meta.longDescription
Date: Fri, 08 Mar 2024 17:17:45 +0000
Message-ID: <294314.patch.409f10ea7852@nixpkgs.nixlore.dev>
In-Reply-To: <294314@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314/commits/409f10ea7852dda56ff4257c03865b940794188b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clevis/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
index b6a84e4f58f2..59bee8fc959f 100644
--- a/pkgs/by-name/cl/clevis/package.nix
+++ b/pkgs/by-name/cl/clevis/package.nix
@@ -84,6 +84,11 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/latchset/clevis";
     description = "Automated Encryption Framework";
+    longDescription = ''
+      Clevis is a pluggable framework for automated decryption. It can be used
+      to provide automated decryption of data or even automated unlocking of
+      LUKS volumes.
+    '';
     changelog = "https://github.com/latchset/clevis/releases/tag/v${version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ AndersonTorres ];
