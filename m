From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hydra-cli: add aleksana to maintainers
Date: Tue, 16 Jul 2024 10:21:21 +0000
Message-ID: <327616.patch.fedfbdea46ed@nixpkgs.nixlore.dev>
In-Reply-To: <327616@nixpkgs.nixlore.dev>
References: <327616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327616/commits/fedfbdea46ed84e69973fc59932c57294a5d438a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/hydra-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/hydra-cli/default.nix b/pkgs/development/tools/misc/hydra-cli/default.nix
index 77090210a878..9e407d9a6feb 100644
--- a/pkgs/development/tools/misc/hydra-cli/default.nix
+++ b/pkgs/development/tools/misc/hydra-cli/default.nix
@@ -46,6 +46,6 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "hydra-cli";
     homepage = "https://github.com/nlewo/hydra-cli";
     license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ lewo ];
+    maintainers = with lib.maintainers; [ lewo aleksana ];
   };
 }
