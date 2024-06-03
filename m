From: "Hannes Hornwall" <hannes@hornwall.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beyond-identity: add hornwall to maintainers
Date: Mon, 03 Jun 2024 07:54:22 +0000
Message-ID: <316834.patch.bf973783aeac@nixpkgs.nixlore.dev>
In-Reply-To: <316834@nixpkgs.nixlore.dev>
References: <316834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316834/commits/bf973783aeac6b2b43d8ceb234537f00c487d10e
X-GitHub-Login: Hornwall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/beyond-identity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
index cb3dcec44557..2eb2fd7a4c20 100644
--- a/pkgs/tools/security/beyond-identity/default.nix
+++ b/pkgs/tools/security/beyond-identity/default.nix
@@ -13,7 +13,7 @@ let
     downloadPage = "https://app.byndid.com/downloads";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ klden ];
+    maintainers = with maintainers; [ klden hornwall ];
     platforms = [ "x86_64-linux" ];
   };
 
