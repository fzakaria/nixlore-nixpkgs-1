From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret: 67 -> 69.3
Date: Mon, 11 Nov 2024 23:27:28 +0000
Message-ID: <355303.patch.cd8426c3a9d0@nixpkgs.nixlore.dev>
In-Reply-To: <355303@nixpkgs.nixlore.dev>
References: <355303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355303/commits/cd8426c3a9d02cd725f58cd58b28ba72eceb5259
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapret/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index 470f65d1b267..6616dbf7eb8c 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret";
-  version = "67";
+  version = "69.3";
 
   src = fetchFromGitHub {
     owner = "bol-van";
     repo = "zapret";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-4TgM0NkvVvdSEJ01SULu+GqpfqokTTErHAt3QkxkLIs=";
+    hash = "sha256-gmNgRlMgPxjLxpc1Pt+py+ojEcwBZSzSsZHF5ymgE6k=";
   };
 
   buildInputs = [ libcap zlib libnetfilter_queue libnfnetlink ];
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "DPI bypass multi platform";
     homepage = "https://github.com/bol-van/zapret";
+    changelog = "https://github.com/bol-van/zapret/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nishimara ];
     mainProgram = "zapret";
