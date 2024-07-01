From: "Richard Davis" <davisrichard437@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fiji: add davisrichard437 as maintainer
Date: Mon, 01 Jul 2024 19:18:09 +0000
Message-ID: <323874.patch.b5d74845fded@nixpkgs.nixlore.dev>
In-Reply-To: <323874@nixpkgs.nixlore.dev>
References: <323874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323874/commits/b5d74845fdedd202f9b7dcf4d84b741ae5d9d326
X-GitHub-Login: davisrichard437
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package has been unmaintained for 8 months.
---
 pkgs/applications/graphics/fiji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
index e4f8b646b4da..412ecbdf1d04 100644
--- a/pkgs/applications/graphics/fiji/default.nix
+++ b/pkgs/applications/graphics/fiji/default.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
       binaryNativeCode
     ];
     license = with lib.licenses; [ gpl2Plus gpl3Plus bsd2 publicDomain ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ davisrichard437 ];
   };
 }
