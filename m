From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocket-casts: add yayayayaka to maintainers
Date: Thu, 22 Aug 2024 09:04:22 +0000
Message-ID: <336506.patch.1d750cd8a267@nixpkgs.nixlore.dev>
In-Reply-To: <336506@nixpkgs.nixlore.dev>
References: <336506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336506/commits/1d750cd8a267326f777d6b6552977bd4f74eed55
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pocket-casts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
index ff45aab23c34..ca5d25dd6a73 100644
--- a/pkgs/applications/audio/pocket-casts/default.nix
+++ b/pkgs/applications/audio/pocket-casts/default.nix
@@ -52,7 +52,7 @@ buildNpmPackage rec {
     description = "Pocket Casts webapp, packaged for the Linux Desktop";
     homepage = "https://github.com/felicianotech/pocket-casts-desktop-app";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ yayayayaka ];
     mainProgram = "pocket-casts";
     platforms = platforms.linux;
   };
