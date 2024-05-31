From: "mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fixed typo
Date: Fri, 31 May 2024 08:11:19 +0000
Message-ID: <316088.patch.198939067833@nixpkgs.nixlore.dev>
In-Reply-To: <316088@nixpkgs.nixlore.dev>
References: <316088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316088/commits/198939067833dfa9335ce65921c0e1f476af3638
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously linked to non-existent github repo.
`sc2 => s2`
---
 pkgs/development/python-modules/s2clientprotocol/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/s2clientprotocol/default.nix b/pkgs/development/python-modules/s2clientprotocol/default.nix
index 43c89aa9e776..3b31602839a2 100644
--- a/pkgs/development/python-modules/s2clientprotocol/default.nix
+++ b/pkgs/development/python-modules/s2clientprotocol/default.nix
@@ -19,7 +19,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "StarCraft II - client protocol.";
-    homepage = "https://github.com/Blizzard/sc2client-proto";
+    homepage = "https://github.com/Blizzard/s2client-proto";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ];
   };
