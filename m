From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] plantuml: add anthonyroussel to maintainers
Date: Sun, 22 Sep 2024 14:47:07 +0000
Message-ID: <343735.patch.3ad1fa85df3d@nixpkgs.nixlore.dev>
In-Reply-To: <343735@nixpkgs.nixlore.dev>
References: <343735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343735/commits/3ad1fa85df3db7c4030fbd6139bcc77b806e19d8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plantuml/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pl/plantuml/package.nix b/pkgs/by-name/pl/plantuml/package.nix
index 1857837fc1cc..cfb35e1d7c63 100644
--- a/pkgs/by-name/pl/plantuml/package.nix
+++ b/pkgs/by-name/pl/plantuml/package.nix
@@ -52,6 +52,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       bjornfor
       Mogria
+      anthonyroussel
     ];
     platforms = lib.platforms.unix;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
