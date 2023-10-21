From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texmacs: unset QT_SCREEN_SCALE_FACTORS
Date: Sat, 21 Oct 2023 12:58:34 +0000
Message-ID: <262540.patch.820cb899bd67@nixpkgs.nixlore.dev>
In-Reply-To: <262540@nixpkgs.nixlore.dev>
References: <262540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262540/commits/820cb899bd678ae5ba73c9f83f7cf562f62e1852
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texmacs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/texmacs/default.nix b/pkgs/applications/editors/texmacs/default.nix
index 00372c1cab8b..96d554438315 100644
--- a/pkgs/applications/editors/texmacs/default.nix
+++ b/pkgs/applications/editors/texmacs/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation {
       git
       python3
     ])
+    "--unset" "QT_SCREEN_SCALE_FACTORS"
   ];
 
   postFixup = ''
