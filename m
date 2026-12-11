From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: 3.14.0 -> 1.2.340
Date: Fri, 11 Dec 2026 18:45:38 +0000
Message-ID: <600957.patch.c68a4557c635@nixpkgs.nixlore.dev>
In-Reply-To: <600957@nixpkgs.nixlore.dev>
References: <600957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600957/commits/c68a4557c635b506ba410cb72ec2ead0ed507213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
index 16c74795bfe0..7de5e689cd57 100644
--- a/pkgs/by-name/we/werf-bin/package.nix
+++ b/pkgs/by-name/we/werf-bin/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "werf-bin";
-  version = "3.14.0";
+  version = "1.2.340";
   __structuredAttrs = true;
 
   src =
@@ -18,15 +18,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     {
       aarch64-darwin = fetchurl {
         url = mkUrl "darwin-arm64";
-        hash = "sha256-GHcixvC+SFPGWP0IJxWz5sjFnP318gd798vUDMrMaV8=";
+        hash = "sha256-Ra1RNiIk5JzLTM5LRxolmDUjGu2do7ciwX0O4/3sb2Y=";
       };
       aarch64-linux = fetchurl {
         url = mkUrl "linux-arm64";
-        hash = "sha256-J4PgW1aa9zJJkDI9vcItdXm8D3KgRJRbaUSyOO+QIMc=";
+        hash = "sha256-qzwprPSBJg7y5EPzLFGA7zoXOa9ehJwq6n8ceeqk84E=";
       };
       x86_64-linux = fetchurl {
         url = mkUrl "linux-amd64";
-        hash = "sha256-jHdV+OYRw2q0ofClP8sGNxeA92UsBRIz9iqTv38Yb84=";
+        hash = "sha256-6+NdMSxuETkguipNXw8MMbbktrlrnOGCP5ZU5tK4qgc=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
