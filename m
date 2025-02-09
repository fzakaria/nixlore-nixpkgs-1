From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] fizz: 2025.02.03.00 -> 2025.02.10.00
Date: Sun, 09 Feb 2025 17:41:27 +0000
Message-ID: <380680.patch.62312139ec64@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/62312139ec644601e9da9f9455e91f2273105e39
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookincubator/fizz/compare/refs/tags/v2025.02.03.00...v2025.02.10.00

Changelog: https://github.com/facebookincubator/fizz/releases/tag/v2025.02.10.00
---
 pkgs/by-name/fi/fizz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 6d9b9ee9ebce..44edf61ea221 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     "bin"
