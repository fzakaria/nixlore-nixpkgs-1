From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ravedude: add mainProgram
Date: Sun, 26 Nov 2023 17:35:48 +0000
Message-ID: <270205.patch.9eab5170f31c@nixpkgs.nixlore.dev>
In-Reply-To: <270205@nixpkgs.nixlore.dev>
References: <270205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270205/commits/9eab5170f31c000d997d4163c4248d4664ca9401
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/ravedude/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
index 1292c6c71f22..225b71897c52 100644
--- a/pkgs/development/tools/rust/ravedude/default.nix
+++ b/pkgs/development/tools/rust/ravedude/default.nix
@@ -29,5 +29,6 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ mit /* or */ asl20 ];
     platforms = platforms.linux;
     maintainers = with maintainers; [ rvarago ];
+    mainProgram = "ravedude";
   };
 }
