From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pwvucontrol: add johnrtitor as maintainer
Date: Mon, 29 Jul 2024 15:18:42 +0000
Message-ID: <330880.patch.0a69e1935a7a@nixpkgs.nixlore.dev>
In-Reply-To: <330880@nixpkgs.nixlore.dev>
References: <330880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330880/commits/0a69e1935a7a6607466c4f214f3828fecc6731f1
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pwvucontrol/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/pwvucontrol/default.nix b/pkgs/applications/audio/pwvucontrol/default.nix
index 80c0917e0ce8..2726f1bedcab 100644
--- a/pkgs/applications/audio/pwvucontrol/default.nix
+++ b/pkgs/applications/audio/pwvucontrol/default.nix
@@ -77,7 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Pipewire Volume Control";
     homepage = "https://github.com/saivert/pwvucontrol";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ figsoda Guanran928 ];
+    maintainers = with lib.maintainers; [
+      figsoda
+      Guanran928
+      johnrtitor
+    ];
     mainProgram = "pwvucontrol";
     platforms = lib.platforms.linux;
   };
