From: "VulpesDaemon" <vulpesdaemon7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] purpur: 1.19.2r1763 -> 1.21.3r2358
Date: Thu, 02 Jan 2025 19:15:38 +0000
Message-ID: <370336.patch.2aaa86686b54@nixpkgs.nixlore.dev>
In-Reply-To: <370336@nixpkgs.nixlore.dev>
References: <370336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370336/commits/2aaa86686b547a8c4e74a5973fc55c58978968b7
X-GitHub-Login: VulpesDaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/purpur/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/purpur/package.nix b/pkgs/by-name/pu/purpur/package.nix
index 74d2d3329243..72ce9190bc43 100644
--- a/pkgs/by-name/pu/purpur/package.nix
+++ b/pkgs/by-name/pu/purpur/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "purpur";
-  version = "1.19.2r1763";
+  version = "1.21.3r2358";
 
   src = fetchurl {
     url = "https://api.purpurmc.org/v2/purpur/${
       builtins.replaceStrings [ "r" ] [ "/" ] version
     }/download";
-    sha256 = "sha256-6wcCwVIGV32YQlgB57qthy6uWtuXGN4G8S7uAAgVyDE=";
+    sha256 = "sha256-RFrP7q1jgKUztF518HA6Jmj1qXa51l1HegMH1wMr5W4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
