From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] picocrypt-cli: add ryand56 as maintainer
Date: Thu, 26 Jun 2025 08:24:32 +0000
Message-ID: <420161.patch.30f94f539da9@nixpkgs.nixlore.dev>
In-Reply-To: <420161@nixpkgs.nixlore.dev>
References: <420161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420161/commits/30f94f539da913d3732f537ef3ec8b01ca00768a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocrypt-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index 0fb4824fde84..37496753a2e2 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -29,7 +29,10 @@ buildGoModule (finalAttrs: {
     description = "Command-line interface for Picocrypt";
     homepage = "https://github.com/Picocrypt/CLI";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = with lib.maintainers; [
+      arthsmn
+      ryand56
+    ];
     mainProgram = "picocrypt";
   };
 })
