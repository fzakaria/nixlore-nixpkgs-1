From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pwvucontrol: add aleksana as maintainer
Date: Wed, 19 Jun 2024 16:03:15 +0000
Message-ID: <321062.patch.f285e7e53849@nixpkgs.nixlore.dev>
In-Reply-To: <321062@nixpkgs.nixlore.dev>
References: <321062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321062/commits/f285e7e538494ce31ced49b9f196ca6598ee38cc
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pwvucontrol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
index 31cb91f177cf..d91941403bb0 100644
--- a/pkgs/applications/audio/pwvucontrol/default.nix
+++ b/pkgs/applications/audio/pwvucontrol/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     description = "Pipewire volume control applet";
     homepage = "https://github.com/saivert/pwvucontrol";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ figsoda Guanran928 ];
+    maintainers = with maintainers; [ figsoda Guanran928 aleksana ];
     mainProgram = "pwvucontrol";
     platforms = platforms.linux;
   };
