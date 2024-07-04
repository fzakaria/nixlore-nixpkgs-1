From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dmd: add meta.changelog
Date: Thu, 04 Jul 2024 21:22:42 +0000
Message-ID: <324679.patch.d5d42f0938f6@nixpkgs.nixlore.dev>
In-Reply-To: <324679@nixpkgs.nixlore.dev>
References: <324679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324679/commits/d5d42f0938f65be9dbd5e53aafac9a1b96757ec6
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmd/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 9bfd2c5ffc9f..3defc1993f92 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -211,6 +211,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Official reference compiler for the D language";
     homepage = "https://dlang.org/";
+    changelog = "https://dlang.org/changelog/${finalAttrs.version}.html";
     # Everything is now Boost licensed, even the backend.
     # https://github.com/dlang/dmd/pull/6680
     license = licenses.boost;
