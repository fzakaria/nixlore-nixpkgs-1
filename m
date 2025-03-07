From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mosquitto: add sikmir to maintainers
Date: Fri, 07 Mar 2025 01:00:09 +0000
Message-ID: <387772.patch.6bb87d36689f@nixpkgs.nixlore.dev>
In-Reply-To: <387772@nixpkgs.nixlore.dev>
References: <387772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387772/commits/6bb87d36689ff0640a086f18ff023c7ed859ffd3
X-GitHub-Login: r-ryantm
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
