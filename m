From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mattermost-desktop: add changelog
Date: Thu, 02 Jan 2025 12:02:53 +0000
Message-ID: <370210.patch.4a49f96c4265@nixpkgs.nixlore.dev>
In-Reply-To: <370210@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210/commits/4a49f96c4265c3f8f66b318eec40f6d00470ec45
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index f2f913962512..2259b85aa791 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation {
     description = "Mattermost Desktop client";
     mainProgram = "mattermost-desktop";
     homepage = "https://about.mattermost.com/";
+    changelog = "https://github.com/mattermost/desktop/releases/tag/${src.tag}";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.asl20;
     platforms = [
