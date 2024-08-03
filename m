From: "Karolis Stasaitis" <stkarolis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apply suggestions from code review
Date: Sat, 03 Aug 2024 20:18:37 +0000
Message-ID: <332070.patch.7871a4460a24@nixpkgs.nixlore.dev>
In-Reply-To: <332070@nixpkgs.nixlore.dev>
References: <332070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332070/commits/7871a4460a242647cb0669eb3e13e950c2518be8
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexis Hildebrandt <afh@surryhill.net>
---
 pkgs/by-name/pa/packetry/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
index 8abfb143b897..b312304912fa 100644
--- a/pkgs/by-name/pa/packetry/package.nix
+++ b/pkgs/by-name/pa/packetry/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "greatscottgadgets";
-    repo = pname;
+    repo = "packetry";
     rev = "v${version}";
     hash = "sha256-GmEv7wkYpSM3ds5AHGa+1IiuAdI2O793d+VtSU9vqag=";
   };
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
   doCheck = false;
 
   meta = with lib; {
-    description = "A fast, intuitive USB 2.0 protocol analysis application for use with Cynthion.";
+    description = "USB 2.0 protocol analysis application for use with Cynthion.";
     homepage = "https://github.com/greatscottgadgets/packetry";
     license = licenses.bsd3;
     maintainers = with maintainers; [ carlossless ];
