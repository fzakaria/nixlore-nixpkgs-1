From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] warehouse: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:45:48 +0000
Message-ID: <601197.patch.9a0400425204@nixpkgs.nixlore.dev>
In-Reply-To: <601197@nixpkgs.nixlore.dev>
References: <601197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601197/commits/9a0400425204408af4e6c44d7fa9c81002be9efb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warehouse/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/warehouse/package.nix b/pkgs/by-name/wa/warehouse/package.nix
index d78541632775..ea4c6da6d69a 100644
--- a/pkgs/by-name/wa/warehouse/package.nix
+++ b/pkgs/by-name/wa/warehouse/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-71nFtOLHVfJn8YW8HihoRnywn3fVr7JCO8ohEI3/Mgo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
