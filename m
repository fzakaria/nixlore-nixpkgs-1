From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cyme: update meta
Date: Mon, 23 Oct 2023 20:20:53 +0000
Message-ID: <263017.patch.1310e498f7ee@nixpkgs.nixlore.dev>
In-Reply-To: <263017@nixpkgs.nixlore.dev>
References: <263017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263017/commits/1310e498f7eeee3383a85f11c37cfa07ff66bf5f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
index e113484ee054..bf2eabff76f3 100644
--- a/pkgs/by-name/cy/cyme/package.nix
+++ b/pkgs/by-name/cy/cyme/package.nix
@@ -29,9 +29,9 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     homepage = "https://github.com/tuna-f1sh/cyme";
     description = "A modern cross-platform lsusb";
-    license = licenses.gpl3Only;
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ h7x4 ];
-    platforms = platforms.unix;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
     mainProgram = "cyme";
   };
 }
