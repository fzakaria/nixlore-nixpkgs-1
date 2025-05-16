From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] adw-gtk3: add myself as maintainer
Date: Fri, 16 May 2025 21:49:43 +0000
Message-ID: <407739.patch.4f91e6463eed@nixpkgs.nixlore.dev>
In-Reply-To: <407739@nixpkgs.nixlore.dev>
References: <407739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407739/commits/4f91e6463eedb45a9ce6a37083f46cfe7f595532
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adw-gtk3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adw-gtk3/package.nix b/pkgs/by-name/ad/adw-gtk3/package.nix
index de4424e7a986..395f60d5571f 100644
--- a/pkgs/by-name/ad/adw-gtk3/package.nix
+++ b/pkgs/by-name/ad/adw-gtk3/package.nix
@@ -32,6 +32,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/lassekongo83/adw-gtk3";
     license = lib.licenses.lgpl21Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ciferkey ];
+    maintainers = with lib.maintainers; [
+      ciferkey
+      Gliczy
+    ];
   };
 })
