From: "bndlfm" <firefliesandlightningbugs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] updating heroic
Date: Tue, 03 Jun 2025 19:26:12 +0000
Message-ID: <413699.patch.992360efd771@nixpkgs.nixlore.dev>
In-Reply-To: <413699@nixpkgs.nixlore.dev>
References: <413699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413699/commits/992360efd7710dabdf79d50bbc7ea4aa58211e8c
X-GitHub-Login: bndlfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heroic-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index f51612b4fbcc..8a5c9b4e2471 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -21,7 +21,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "heroic-unwrapped";
-  version = "2.16.1";
+  version = "2.17.0";
 
   src = fetchFromGitHub {
     owner = "Heroic-Games-Launcher";
