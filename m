From: "Trent Steel" <trsteel88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Fix typo
Date: Tue, 07 May 2024 00:49:34 +0000
Message-ID: <309681.patch.8e8d85648957@nixpkgs.nixlore.dev>
In-Reply-To: <309681@nixpkgs.nixlore.dev>
References: <309681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309681/commits/8e8d856489576f20ef69fc500f3a3303df455c9a
X-GitHub-Login: trsteel88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformsh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
index 436a58b78838..e7ce32526c72 100644
--- a/pkgs/by-name/pl/platformsh/package.nix
+++ b/pkgs/by-name/pl/platformsh/package.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
 
   sourceRoot = ".";
   installPhase = ''
-    install -Dm755 platformsh-cli $out/bin/platformsh
+    install -Dm755 platformsh $out/bin/platformsh
   '';
 
   meta = {
