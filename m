From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ncspot: add getchoo as maintainer
Date: Thu, 17 Oct 2024 00:03:15 +0000
Message-ID: <349167.patch.1bf991d3ee63@nixpkgs.nixlore.dev>
In-Reply-To: <349167@nixpkgs.nixlore.dev>
References: <349167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349167/commits/1bf991d3ee637940ab0e0b269d918ffad56bfe35
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncspot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index d6826299049e..08bc03048e54 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -94,7 +94,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/hrkfdn/ncspot";
     changelog = "https://github.com/hrkfdn/ncspot/releases/tag/v${version}";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ liff ];
+    maintainers = with lib.maintainers; [
+      liff
+      getchoo
+    ];
     mainProgram = "ncspot";
   };
 }
