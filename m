From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whatweb: fix unpatched ruby shebangs
Date: Sat, 12 Dec 2026 12:27:27 +0000
Message-ID: <601315.patch.36468a892662@nixpkgs.nixlore.dev>
In-Reply-To: <601315@nixpkgs.nixlore.dev>
References: <601315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601315/commits/36468a89266287aca503647920116ed794bd564f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whatweb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wh/whatweb/package.nix b/pkgs/by-name/wh/whatweb/package.nix
index 8402e103339b..34610e034e0c 100644
--- a/pkgs/by-name/wh/whatweb/package.nix
+++ b/pkgs/by-name/wh/whatweb/package.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bashNonInteractive
+    ruby_3_4
     gems
   ];
 
