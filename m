From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] eiskaltdcpp: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:33 +0000
Message-ID: <579597.patch.f4073ed5de92@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/f4073ed5de92add7392803ce51b3fa1641ebba18
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091933.eBp5LSuk6b01m5udFdztTTkonIcUeNpZMY4UbrmCHT4@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ei/eiskaltdcpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ei/eiskaltdcpp/package.nix b/pkgs/by-name/ei/eiskaltdcpp/package.nix
index 2ad7093b1981..47656513a933 100644
--- a/pkgs/by-name/ei/eiskaltdcpp/package.nix
+++ b/pkgs/by-name/ei/eiskaltdcpp/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation {
 
   postInstall = ''
     ln -s $out/bin/$pname-qt $out/bin/$pname
+    install -Dm644 ../eiskaltdcpp-qt/eiskaltdcpp-qt.appdata.xml $out/share/metainfo/com.github.eiskaltdcpp.metainfo.xml
   '';
 
   preFixup = ''
