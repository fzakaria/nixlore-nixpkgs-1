From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] supergfxctl-plasmoid: remove mainProgram, as it doesn't apply since it doesn't output a binary
Date: Mon, 27 May 2024 21:51:49 +0000
Message-ID: <315196.patch.94db6f9035b2@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/94db6f9035b23dde8b3e10b4d1cefdc4d9da56b7
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/supergfxctl-plasmoid/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
index 50f7afa51389..1dbc8fdc871d 100644
--- a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
+++ b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation rec {
       KDE Plasma plasmoid for supergfxctl
       Built as a C++/QML Plasmoid
     '';
-    mainProgram = "supergfxctl-plasmoid";
     license = licenses.mpl20;
     homepage = "https://gitlab.com/Jhyub/supergfxctl-plasmoid";
     maintainers = with maintainers; [ johnylpm ];
