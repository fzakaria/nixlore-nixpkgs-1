From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mattermost-desktop: add yayayayaka to maintainers
Date: Mon, 16 Sep 2024 10:36:00 +0000
Message-ID: <342267.patch.3d66142039ae@nixpkgs.nixlore.dev>
In-Reply-To: <342267@nixpkgs.nixlore.dev>
References: <342267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342267/commits/3d66142039ae1203bbe35a9761c7a0c8e0dc1b8e
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mattermost-desktop/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
index 41c27ed7c19c..3573052eaf16 100644
--- a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.asl20;
     platforms = [ "x86_64-linux" "aarch64-linux" ];
-    maintainers = [ maintainers.joko ];
+    maintainers = with maintainers; [ joko yayayayaka ];
   };
 }
