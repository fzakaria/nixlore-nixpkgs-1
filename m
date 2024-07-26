From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] armcord: add water-sucks as maintainer
Date: Fri, 26 Jul 2024 19:36:20 +0000
Message-ID: <330251.patch.b7cba6a511e6@nixpkgs.nixlore.dev>
In-Reply-To: <330251@nixpkgs.nixlore.dev>
References: <330251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330251/commits/b7cba6a511e630149216f65555df82f3ebd1a933
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/armcord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
index b2be77f2dba3..7055a998d1fc 100644
--- a/pkgs/applications/networking/instant-messengers/armcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/armcord/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     homepage = "https://armcord.app";
     downloadPage = "https://github.com/ArmCord/ArmCord";
     license = licenses.osl3;
-    maintainers = with maintainers; [ wrmilling ];
+    maintainers = with maintainers; [ wrmilling water-sucks ];
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     mainProgram = "armcord";
   };
