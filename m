From: "Kristian Nedrevold-Hansen" <kristian@krined.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleep: 0.0.7 -> 0.0.8
Date: Wed, 18 Sep 2024 20:27:42 +0000
Message-ID: <342879.patch.97e8a6729bf7@nixpkgs.nixlore.dev>
In-Reply-To: <342879@nixpkgs.nixlore.dev>
References: <342879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342879/commits/97e8a6729bf78e11f3a56f6265fe0fb00e824431
X-GitHub-Login: KristianAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleep/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
index 190f971ffb82..e0ce5ace446f 100644
--- a/pkgs/by-name/bl/bleep/package.nix
+++ b/pkgs/by-name/bl/bleep/package.nix
@@ -18,15 +18,15 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-dB8reN5rTlY5czFH7BaRya7qBa6czAIH2NkFWZh81ek=";
-      x86_64-darwin = "sha256-tpUcduCPCbVVaYZZOhWdPlN6SW3LGZPWSO9bDStVDms=";
-      aarch64-darwin = "sha256-V8QGF3Dpuy9I6CqKsJRHBHRdaLhc4XKZkv/rI7zs+qQ=";
+      x86_64-linux = "sha256-IgdIYQffNj2L3NQvP/no7ax1FQQ/FMPOAuUwQUCK1Cs=";
+      x86_64-darwin = "sha256-h8TlNCRUFOGGffnoVshKXIjC+ZlhB76dGMLYvEQdspA=";
+      aarch64-darwin = "sha256-tzjYmyBTwCt1ibUgfEsjr6RsLCumaURerw8c79LdzsI=";
     }
     ."${stdenvNoCC.system}" or (throw "unsupported system ${stdenvNoCC.hostPlatform.system}");
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bleep";
-  version = "0.0.7";
+  version = "0.0.8";
 
   src = fetchzip {
     url = "https://github.com/oyvindberg/bleep/releases/download/v${finalAttrs.version}/bleep-${platform}.tar.gz";
