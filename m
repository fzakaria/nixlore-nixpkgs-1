From: "Sebastian Johansson" <dusty@chcl.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lprint: remove self from maintainer list
Date: Sun, 28 Apr 2024 18:02:23 +0000
Message-ID: <307526.patch.20d28dbcb360@nixpkgs.nixlore.dev>
In-Reply-To: <307526@nixpkgs.nixlore.dev>
References: <307526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307526/commits/20d28dbcb3601903e377ccb28a6a145810017a97
X-GitHub-Login: ChlorideCull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lp/lprint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lp/lprint/package.nix b/pkgs/by-name/lp/lprint/package.nix
index 26167ccb0d6c..deefd68a73b4 100644
--- a/pkgs/by-name/lp/lprint/package.nix
+++ b/pkgs/by-name/lp/lprint/package.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/michaelrsweet/lprint";
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ChlorideCull ];
+    maintainers = with maintainers; [ ];
   };
 }
