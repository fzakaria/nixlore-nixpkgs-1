From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] ciscoPacketTracer7: disown
Date: Wed, 14 May 2025 18:46:08 +0000
Message-ID: <407113.patch.4a29adb035ac@nixpkgs.nixlore.dev>
In-Reply-To: <407113@nixpkgs.nixlore.dev>
References: <407113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407113/commits/4a29adb035ac8c98caaa8da5f2b2dfc1281b2020
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
(cherry picked from commit 005fca65323f3c7016e7a05c37978c156649731c)
---
 pkgs/by-name/ci/ciscoPacketTracer7/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
index 982d7a8bc168..31d9f51bf85e 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer7/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation {
     homepage = "https://www.netacad.com/courses/packet-tracer";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ lucasew ];
+    maintainers = [];
     platforms = [ "x86_64-linux" ];
   };
 }
