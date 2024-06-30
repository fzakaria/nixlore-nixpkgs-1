From: "mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.s2clientprotocol: fix `meta.homepage` url
Date: Sun, 30 Jun 2024 21:16:30 +0000
Message-ID: <323667.patch.de6273da664a@nixpkgs.nixlore.dev>
In-Reply-To: <323667@nixpkgs.nixlore.dev>
References: <323667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323667/commits/de6273da664abba0d1ad4ddde0de82dc488dc8b5
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously linked to non-existent github repo.
`sc2 => s2`
---
 pkgs/development/python-modules/s2clientprotocol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
index ea4dc582c547..a4a729ce4280 100644
--- a/pkgs/development/python-modules/s2clientprotocol/default.nix
+++ b/pkgs/development/python-modules/s2clientprotocol/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "StarCraft II - client protocol";
-    homepage = "https://github.com/Blizzard/sc2client-proto";
+    homepage = "https://github.com/Blizzard/s2client-proto";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
