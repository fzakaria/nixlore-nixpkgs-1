From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/41] swaybg: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:49 +0000
Message-ID: <419017.patch.2aa8072235fa@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/2aa8072235faae110bc8f7008ca9866da722359c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e1c2b0876e1783003fa6a201136b96d3a4a750d)
---
 pkgs/by-name/sw/swaybg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 2d854647d1fc..846a4d5d19b3 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -60,7 +60,10 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     mainProgram = "swaybg";
-    maintainers = with maintainers; [ primeos ];
+    maintainers = with maintainers; [
+      primeos
+      ryan4yin
+    ];
     platforms = platforms.linux;
   };
 }
