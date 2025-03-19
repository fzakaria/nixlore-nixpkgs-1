From: "Kavelach" <kavelach@kavela.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.20.4 -> 1.20.5
Date: Wed, 19 Mar 2025 23:17:01 +0000
Message-ID: <391401.patch.9ed58218dd85@nixpkgs.nixlore.dev>
In-Reply-To: <391401@nixpkgs.nixlore.dev>
References: <391401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391401/commits/9ed58218dd85e5161c64cbfe026c65aea4153891
X-GitHub-Login: KamilBaczkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 8c59ae716d33..2b42375bae07 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.4";
+  version = "1.20.5";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-Hgp2u/y2uPnJhAmPpwof76/woFGz4ISUXU+FIRMjMuQ=";
+    hash = "sha256-qpTWZ1nG4yrYgVvonZ3btIwhCK6S+aipq4H3b9FE3vI=";
   };
 
   nativeBuildInputs = [
