From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copilot-language-server: add wattmto as a maintainer
Date: Sat, 08 Mar 2025 13:01:15 +0000
Message-ID: <388201.patch.914349126505@nixpkgs.nixlore.dev>
In-Reply-To: <388201@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201/commits/9143491265056eb6491d98cfe9a9c3fdc4b5216d
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copilot-language-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index 0e5105234f86..7921fde702fd 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -69,6 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       arunoruto
+      wattmto
     ];
   };
 })
