From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: add phanirithvij to maintainers
Date: Sat, 26 Apr 2025 13:21:48 +0000
Message-ID: <402023.patch.ed0daad29216@nixpkgs.nixlore.dev>
In-Reply-To: <402023@nixpkgs.nixlore.dev>
References: <402023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402023/commits/ed0daad2921605f38506e0a48dda3653830e65fb
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/dp/dprint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index a54dc2af687a..fcb400baf9a4 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -74,6 +74,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [
       khushraj
       kachick
+      phanirithvij
     ];
     mainProgram = "dprint";
   };
