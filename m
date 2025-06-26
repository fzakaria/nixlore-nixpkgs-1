From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pam_rssh: add xyenon as maintainer
Date: Thu, 26 Jun 2025 07:34:01 +0000
Message-ID: <420141.patch.34565774c8ad@nixpkgs.nixlore.dev>
In-Reply-To: <420141@nixpkgs.nixlore.dev>
References: <420141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420141/commits/34565774c8ad02b7ca71509b4536a82f8cf5f5b0
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_rssh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pam_rssh/package.nix b/pkgs/by-name/pa/pam_rssh/package.nix
index 050b551be7d5..c128b3efd140 100644
--- a/pkgs/by-name/pa/pam_rssh/package.nix
+++ b/pkgs/by-name/pa/pam_rssh/package.nix
@@ -74,6 +74,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/z4yx/pam_rssh";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ kranzes ];
+    maintainers = with maintainers; [
+      kranzes
+      xyenon
+    ];
   };
 }
