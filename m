From: "Sander Hollaar" <sander@humilis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduvpn-client: change repository to codeberg.org
Date: Sat, 01 Mar 2025 16:25:45 +0000
Message-ID: <386136.patch.e06ad9501b9b@nixpkgs.nixlore.dev>
In-Reply-To: <386136@nixpkgs.nixlore.dev>
References: <386136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386136/commits/e06ad9501b9b9322d89acc1d2ff5caa376ef8d35
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduvpn-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
index c0325f50d9c4..8bccd6c70fee 100644
--- a/pkgs/by-name/ed/eduvpn-client/package.nix
+++ b/pkgs/by-name/ed/eduvpn-client/package.nix
@@ -17,7 +17,7 @@ python3Packages.buildPythonApplication rec {
   format = "pyproject";
 
   src = fetchurl {
-    url = "https://github.com/eduvpn/python-${pname}/releases/download/${version}/python-${pname}-${version}.tar.xz";
+    url = "https://codeberg.org/eduVPN/linux-app/releases/download/${version}/python-${pname}-${version}.tar.xz";
     hash = "sha256-IHRIjryAIeGcFqz5BMWsE0/gClaSmnwWhjc1f1c69vk=";
   };
 
@@ -45,9 +45,9 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = with lib; {
-    changelog = "https://raw.githubusercontent.com/eduvpn/python-eduvpn-client/${version}/CHANGES.md";
+    changelog = "https://codeberg.org/eduVPN/linux-app/raw/tag/${version}/CHANGES.md";
     description = "Linux client for eduVPN";
-    homepage = "https://github.com/eduvpn/python-eduvpn-client";
+    homepage = "https://codeberg.org/eduVPN/linux-app";
     license = licenses.gpl3Plus;
     mainProgram = "eduvpn-gui";
     maintainers = with maintainers; [
