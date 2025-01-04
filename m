From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdwarf: 0.9.2 -> 0.11.1
Date: Sat, 04 Jan 2025 10:07:42 +0000
Message-ID: <370814.patch.254bdfa5bf66@nixpkgs.nixlore.dev>
In-Reply-To: <370814@nixpkgs.nixlore.dev>
References: <370814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370814/commits/254bdfa5bf6694764c75afec3b54bb8bce9fadc6
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/davea42/libdwarf-code/releases/tag/v0.11.1
https://github.com/davea42/libdwarf-code/releases/tag/v0.11.0
https://github.com/davea42/libdwarf-code/releases/tag/v0.10.1
https://github.com/davea42/libdwarf-code/releases/tag/v0.10.0
---
 pkgs/by-name/li/libdwarf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdwarf/package.nix b/pkgs/by-name/li/libdwarf/package.nix
index 65820422e347..539940259b58 100644
--- a/pkgs/by-name/li/libdwarf/package.nix
+++ b/pkgs/by-name/li/libdwarf/package.nix
@@ -5,9 +5,9 @@
 }:
 
 callPackage ./common.nix rec {
-  version = "0.9.2";
+  version = "0.11.1";
   url = "https://www.prevanders.net/libdwarf-${version}.tar.xz";
-  hash = "sha512-9QK22kuW1ZYtoRl8SuUiv9soWElsSvGYEJ2ETgAhMYyypevJyM+fwuRDmZfKlUXGUMpPKPDZbLZrBcm4m5jy+A==";
+  hash = "sha512:d927b1d0e8dd1540c2f5da2a9d39b2914bb48225b2b9bdca94e7b36349358e1f537044eadc345f11d75de717fdda07ad99a8a7a5eb45e64fe4c79c37e165012f";
   buildInputs = [
     zlib
     zstd
