From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] decoder: remove gnome circle team from maintainers
Date: Tue, 24 Dec 2024 06:24:33 +0000
Message-ID: <367823.patch.416dba7914c3@nixpkgs.nixlore.dev>
In-Reply-To: <367823@nixpkgs.nixlore.dev>
References: <367823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367823/commits/416dba7914c3ea7fe6db269d8b939939d184477a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was mistakenly placed here instead of in `gnome-decoder`
---
 pkgs/by-name/de/decoder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/decoder/package.nix b/pkgs/by-name/de/decoder/package.nix
index 91f9cd827538..92478c1ab0d3 100644
--- a/pkgs/by-name/de/decoder/package.nix
+++ b/pkgs/by-name/de/decoder/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     mainProgram = "decoder";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ Luflosi ] ++ lib.teams.gnome-circle.members;
+    maintainers = with maintainers; [ Luflosi ];
   };
 }
