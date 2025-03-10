From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] samsung-unified-linux-driver 4.01.17: unify derivation name
Date: Mon, 10 Mar 2025 16:06:35 +0000
Message-ID: <388732.patch.0b59ddc82dd9@nixpkgs.nixlore.dev>
In-Reply-To: <388732@nixpkgs.nixlore.dev>
References: <388732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388732/commits/0b59ddc82dd9c427128fd7dc94f125dfa7a381a6
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the name of the derivation in
`pkgs/misc/cups/drivers/samsung/4.01.17.nix` from
"samsung-UnifiedLinuxDriver" to "samsung-unified-linux-driver",
so that it matches the names of the other versions declared
in `pkgs/misc/cups/drivers/samsung/1.00.37.nix` and in
`pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/package.nix`.
---
 pkgs/misc/cups/drivers/samsung/4.01.17.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/cups/drivers/samsung/4.01.17.nix b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
index 47ab13fecbe4..77e83c32aa69 100644
--- a/pkgs/misc/cups/drivers/samsung/4.01.17.nix
+++ b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
@@ -33,7 +33,7 @@ let
     + ":$out/lib:${lib.getLib stdenv.cc.cc}/lib${appendPath}";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "samsung-UnifiedLinuxDriver";
+  pname = "samsung-unified-linux-driver";
   version = "4.01.17";
 
   src = fetchurl {
