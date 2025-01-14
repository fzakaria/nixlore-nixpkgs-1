From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stellarsolver: add returntoreality to maintainers
Date: Tue, 14 Jan 2025 10:26:41 +0000
Message-ID: <373694.patch.2c6c4b87d960@nixpkgs.nixlore.dev>
In-Reply-To: <373694@nixpkgs.nixlore.dev>
References: <373694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373694/commits/2c6c4b87d96033bac062200e07bb763a5651f6cd
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stellarsolver/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stellarsolver/package.nix b/pkgs/by-name/st/stellarsolver/package.nix
index cf63d55ed9ff..b871365599e1 100644
--- a/pkgs/by-name/st/stellarsolver/package.nix
+++ b/pkgs/by-name/st/stellarsolver/package.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/rlancaste/stellarsolver";
     description = "Astrometric plate solving library";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ hjones2199 ];
+    maintainers = with maintainers; [
+      hjones2199
+      returntoreality
+    ];
     platforms = platforms.unix;
   };
 })
