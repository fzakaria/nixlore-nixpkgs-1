From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] cups: add meta.changelog
Date: Sat, 12 Dec 2026 15:19:40 +0000
Message-ID: <601400.patch.65ec1abce5c2@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/65ec1abce5c2d14db8e011200b5f5f27417299c2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151940.5pIQI8iWJjCt8HRnd8PQk5EE_mjuowgux4dT6B2Hy3c@z>

---
 pkgs/by-name/cu/cups/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 7c0acda11772..79712d97ccab 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -188,6 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://openprinting.github.io/cups/";
     description = "Standards-based printing system for UNIX";
+    changelog = "https://github.com/OpenPrinting/cups/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       nick-linux
