From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ps3netsrv: mark darwin build as broken
Date: Thu, 09 Nov 2023 21:49:01 +0000
Message-ID: <266535.patch.1e54db172ce7@nixpkgs.nixlore.dev>
In-Reply-To: <266535@nixpkgs.nixlore.dev>
References: <266535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266535/commits/1e54db172ce746032f1e251d5b89205a57deb7e3
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ps3netsrv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/ps3netsrv/default.nix b/pkgs/servers/ps3netsrv/default.nix
index 51ab46ec73b9..ea9e8d9f199c 100644
--- a/pkgs/servers/ps3netsrv/default.nix
+++ b/pkgs/servers/ps3netsrv/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     description = "PS3 Net Server (mod by aldostools)";
     homepage = "https://github.com/aldostools/webMAN-MOD/";
     license = lib.licenses.gpl3;
+    broken = stdenv.isDarwin;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ makefu ];
     mainProgram = "ps3netsrv";
