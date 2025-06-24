From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] morewaita-icon-theme: add kachick as maintainer
Date: Tue, 24 Jun 2025 10:47:12 +0000
Message-ID: <419521.patch.eb90549d9a79@nixpkgs.nixlore.dev>
In-Reply-To: <419521@nixpkgs.nixlore.dev>
References: <419521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419521/commits/eb90549d9a799d101511ef7610eda043e8fff6b3
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morewaita-icon-theme/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 5ae6511ba667..0d6206d416d5 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -41,6 +41,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/somepaulo/MoreWaita";
     license = with lib.licenses; [ gpl3Only ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pkosel ];
+    maintainers = with lib.maintainers; [
+      pkosel
+      kachick
+    ];
   };
 })
