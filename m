From: "CodeRadu" <47945947+CodeRadu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] flipperzero-toolchain: add platforms
Date: Sat, 23 Mar 2024 13:23:45 +0000
Message-ID: <298361.patch.7d2075083fa1@nixpkgs.nixlore.dev>
In-Reply-To: <298361@nixpkgs.nixlore.dev>
References: <298361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298361/commits/7d2075083fa12b11ddb091a0740f31beb0d60039
X-GitHub-Login: CodeRadu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/flipperzero-toolchain/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/flipperzero-toolchain/default.nix b/pkgs/development/tools/misc/flipperzero-toolchain/default.nix
index 67a39bfa97b1..de4279018dcb 100644
--- a/pkgs/development/tools/misc/flipperzero-toolchain/default.nix
+++ b/pkgs/development/tools/misc/flipperzero-toolchain/default.nix
@@ -39,5 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/flipperdevices/flipperzero-toolchain";
     license = licenses.gpl3;
     maintainers = with maintainers; [ CodeRadu ];
+    platforms = platforms.linux;
   };
 }
