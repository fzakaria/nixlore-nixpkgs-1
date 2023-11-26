From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: add missing pyqrcode to otp component
Date: Sun, 26 Nov 2023 21:42:24 +0000
Message-ID: <270271.patch.fa00836a2213@nixpkgs.nixlore.dev>
In-Reply-To: <270271@nixpkgs.nixlore.dev>
References: <270271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270271/commits/fa00836a2213465a1bf10b85abd223511e92bbea
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 0ed97c596724..3d63cb46f23e 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -3149,6 +3149,7 @@
     ];
     "otp" = ps: with ps; [
       pyotp
+      pyqrcode
     ];
     "overkiz" = ps: with ps; [
       pyoverkiz
