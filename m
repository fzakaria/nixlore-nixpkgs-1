From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] fucking fu
Date: Sat, 11 Jan 2025 17:30:23 +0000
Message-ID: <372991.patch.33e155200a77@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/33e155200a77e40c70dbef29b6c55fc212f35454
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 9e912df46a78..9d6054037246 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation rec {
   name = "WarThunder";
   pname = "War-Thunder";
-  version = "086d99e";
+  version = "b1de644";
 
   src = fetchurl {
     url = "https://github.com/Mephist0phel3s/War-Thunder/archive/refs/tags/086d99e.tar.gz";
