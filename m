From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alice-lg: fix invalid test name
Date: Wed, 18 Dec 2024 00:27:18 +0000
Message-ID: <366028.patch.35ebffc79305@nixpkgs.nixlore.dev>
In-Reply-To: <366028@nixpkgs.nixlore.dev>
References: <366028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366028/commits/35ebffc79305c7d4277bfcdd9edce2acc7dd4dd9
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/alice-lg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/alice-lg.nix b/nixos/tests/alice-lg.nix
index 177f7364685d..7397ed3779dc 100644
--- a/nixos/tests/alice-lg.nix
+++ b/nixos/tests/alice-lg.nix
@@ -13,7 +13,7 @@ let
   inherit (pkgs.lib) optionalString;
 in
 makeTest {
-  name = "birdwatcher";
+  name = "alice-lg";
   nodes = {
     host1 = {
       environment.systemPackages = with pkgs; [ jq ];
