From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] update license and description
Date: Mon, 10 Feb 2025 18:10:44 +0000
Message-ID: <380960.patch.d725073e4833@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960/commits/d725073e48339885c92dcb40c96d5e7007083607
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index 0e84045df621..ece428d00557 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -70,10 +70,10 @@ rustPlatform.buildRustPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Cool new OpenPGP implementation";
+    description = "A command line application exposing a useful set of OpenPGP functionality for common tasks.";
     homepage = "https://sequoia-pgp.org/";
     changelog = "https://gitlab.com/sequoia-pgp/sequoia-sq/-/blob/v${version}/NEWS";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       minijackson
       doronbehar
