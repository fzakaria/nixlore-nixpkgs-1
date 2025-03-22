From: "Alexandre Abreu" <git@abreu.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vintagestory: 1.20.5 -> 1.20.6
Date: Sat, 22 Mar 2025 13:35:05 +0000
Message-ID: <392098.patch.5dadb8da2cbf@nixpkgs.nixlore.dev>
In-Reply-To: <392098@nixpkgs.nixlore.dev>
References: <392098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392098/commits/5dadb8da2cbf345ae6df28d3e98cdc3c8f0722f5
X-GitHub-Login: xbreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index 2b42375bae07..17ba8a23d8ad 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -21,11 +21,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vintagestory";
-  version = "1.20.5";
+  version = "1.20.6";
 
   src = fetchurl {
     url = "https://cdn.vintagestory.at/gamefiles/stable/vs_client_linux-x64_${version}.tar.gz";
-    hash = "sha256-qpTWZ1nG4yrYgVvonZ3btIwhCK6S+aipq4H3b9FE3vI=";
+    hash = "sha256-/4ITVd/vdQaM9uWgpp1//XF2W+HgEBKkZlGvW2csECk=";
   };
 
   nativeBuildInputs = [
