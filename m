From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/pi/picocrypt-cli/package.nix
Date: Thu, 11 Jul 2024 17:57:43 +0000
Message-ID: <326360.patch.596adef98132@nixpkgs.nixlore.dev>
In-Reply-To: <326360@nixpkgs.nixlore.dev>
References: <326360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326360/commits/596adef9813271599b6a8625d790c40819908504
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picocrypt-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index 31a38707c8a7..71c885fe7f29 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
   CGO_ENABLED = 1;
 
   meta = {
-    description = "A command-line interface for Picocrypt";
+    description = "Command-line interface for Picocrypt";
     homepage = "https://github.com/Picocrypt/CLI";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ arthsmn ];
