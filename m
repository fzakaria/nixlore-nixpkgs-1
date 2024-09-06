From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] amp: add aleksana to maintainers
Date: Fri, 06 Sep 2024 01:57:59 +0000
Message-ID: <339951.patch.e0dc3fd4285c@nixpkgs.nixlore.dev>
In-Reply-To: <339951@nixpkgs.nixlore.dev>
References: <339951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339951/commits/e0dc3fd4285cc2cc570e7ea2bb7a9b94380d9528
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp/package.nix b/pkgs/by-name/am/amp/package.nix
index 36cc922420ce..ebb662ee11c8 100644
--- a/pkgs/by-name/am/amp/package.nix
+++ b/pkgs/by-name/am/amp/package.nix
@@ -55,7 +55,10 @@ rustPlatform.buildRustPackage rec {
     description = "Modern text editor inspired by Vim";
     homepage = "https://amp.rs";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ sb0 ];
+    maintainers = with lib.maintainers; [
+      sb0
+      aleksana
+    ];
     mainProgram = "amp";
   };
 }
