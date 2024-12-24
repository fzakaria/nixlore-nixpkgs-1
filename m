From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome-decoder: add gnome circle team to maintainers
Date: Tue, 24 Dec 2024 06:24:34 +0000
Message-ID: <367823.patch.6a698fb3cef9@nixpkgs.nixlore.dev>
In-Reply-To: <367823@nixpkgs.nixlore.dev>
References: <367823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367823/commits/6a698fb3cef910915c321ca606c9fa189c4656dc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gnome-decoder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
index cc4661111bb9..df8c43f39870 100644
--- a/pkgs/applications/graphics/gnome-decoder/default.nix
+++ b/pkgs/applications/graphics/gnome-decoder/default.nix
@@ -86,6 +86,6 @@ clangStdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     mainProgram = "decoder";
-    maintainers = with maintainers; [ zendo ];
+    maintainers = with maintainers; [ zendo ] ++ lib.teams.gnome-circle.members;
   };
 }
