From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ultrastar-manager: specify mainProgram
Date: Tue, 31 Dec 2024 13:45:52 +0000
Message-ID: <369670.patch.9bafcc250731@nixpkgs.nixlore.dev>
In-Reply-To: <369670@nixpkgs.nixlore.dev>
References: <369670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369670/commits/9bafcc2507315bcdacaf3144cd18e041d2de3c7b
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ultrastar-manager/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/ultrastar-manager/default.nix b/pkgs/tools/misc/ultrastar-manager/default.nix
index 2c0d3b5d0f8f..8017c5653531 100644
--- a/pkgs/tools/misc/ultrastar-manager/default.nix
+++ b/pkgs/tools/misc/ultrastar-manager/default.nix
@@ -139,6 +139,7 @@ mkDerivation {
 
   meta = with lib; {
     description = "Ultrastar karaoke song manager";
+    mainProgram = "UltraStar-Manager";
     homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Manager";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ Profpatsch ];
