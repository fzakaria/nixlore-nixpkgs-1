From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] guile_1_8_8: set strictDeps as true
Date: Fri, 04 Oct 2024 22:47:16 +0000
Message-ID: <346539.patch.93e6614d22fb@nixpkgs.nixlore.dev>
In-Reply-To: <346539@nixpkgs.nixlore.dev>
References: <346539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346539/commits/93e6614d22fb00941b1f109f80b27504eb81bcf1
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile_1_8_8/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gu/guile_1_8_8/package.nix b/pkgs/by-name/gu/guile_1_8_8/package.nix
index b02e71da50eb..1a7eb0d861e0 100644
--- a/pkgs/by-name/gu/guile_1_8_8/package.nix
+++ b/pkgs/by-name/gu/guile_1_8_8/package.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   setOutputFlags = false; # $dev gets into $lib otherwise
 
+  strictDeps = true;
+
   setupHook = ./setup-hook.sh;
 
   passthru = {
