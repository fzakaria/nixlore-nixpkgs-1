From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] mosquitto: add sikmir to maintainers
Date: Thu, 13 Mar 2025 03:19:21 +0000
Message-ID: <389421.patch.b220b0a0d7ae@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/b220b0a0d7aeabc3869c41d820d26fc47acedf3c
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mosquitto/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mosquitto/package.nix b/pkgs/by-name/mo/mosquitto/package.nix
index 71d82023f021..4a1c2f6a3f17 100644
--- a/pkgs/by-name/mo/mosquitto/package.nix
+++ b/pkgs/by-name/mo/mosquitto/package.nix
@@ -89,7 +89,10 @@ stdenv.mkDerivation rec {
     homepage = "https://mosquitto.org/";
     changelog = "https://github.com/eclipse/mosquitto/blob/v${version}/ChangeLog.txt";
     license = lib.licenses.epl10;
-    maintainers = [ lib.maintainers.peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      sikmir
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "mosquitto";
   };
