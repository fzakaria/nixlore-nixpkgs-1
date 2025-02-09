From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] mvfst: 2025.02.03.00 -> 2025.02.10.00
Date: Sun, 09 Feb 2025 17:41:28 +0000
Message-ID: <380680.patch.d88b6f86de3e@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/d88b6f86de3e497ba3563c0ff4561095fc507bd2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/mvfst/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/mv/mvfst/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index b9f957d6e725..edc2a6808b6f 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     "bin"
