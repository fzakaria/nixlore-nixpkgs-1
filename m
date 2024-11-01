From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] riffdiff: add getchoo to maintainers
Date: Fri, 01 Nov 2024 17:14:29 +0000
Message-ID: <352930.patch.a0266126ce65@nixpkgs.nixlore.dev>
In-Reply-To: <352930@nixpkgs.nixlore.dev>
References: <352930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352930/commits/a0266126ce657b5db22c2c6e749e4efff6d8c7be
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riffdiff/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index 939705da864b..d015f56ff5b7 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -30,7 +30,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/walles/riff";
     changelog = "https://github.com/walles/riff/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ johnpyp ];
+    maintainers = with lib.maintainers; [
+      johnpyp
+      getchoo
+    ];
     mainProgram = "riff";
   };
 }
