From: "Alessio" <35380179+AlecsFerra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albert: make albert run correctly under wayland
Date: Fri, 20 Oct 2023 20:54:00 +0000
Message-ID: <262377.patch.acb0bfe16e6e@nixpkgs.nixlore.dev>
In-Reply-To: <262377@nixpkgs.nixlore.dev>
References: <262377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262377/commits/acb0bfe16e6e90db9919416b6bb11d7a8b3092f7
X-GitHub-Login: AlecsFerra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #246841
---
 pkgs/applications/misc/albert/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
index a9008283dd28..ceb74f7b0a32 100644
--- a/pkgs/applications/misc/albert/default.nix
+++ b/pkgs/applications/misc/albert/default.nix
@@ -10,6 +10,7 @@
 , qtscxml
 , qtsvg
 , qtdeclarative
+, qtwayland
 , qt5compat
 , wrapQtAppsHook
 , nix-update-script
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtscxml
     qtsvg
     qtdeclarative
+    qtwayland
     qt5compat
   ] ++ (with python3Packages; [ python pybind11 ]);
 
