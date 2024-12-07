From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pololu-jrk-g2-software: rev -> tag
Date: Sat, 07 Dec 2024 22:30:48 +0000
Message-ID: <362957.patch.2113a4d89e42@nixpkgs.nixlore.dev>
In-Reply-To: <362957@nixpkgs.nixlore.dev>
References: <362957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362957/commits/2113a4d89e427da414d780d7d3a56a6c0ba3075a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pololu-jrk-g2-software/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pololu-jrk-g2-software/package.nix b/pkgs/by-name/po/pololu-jrk-g2-software/package.nix
index 5ea9a5394254..7bf7a02b5e6c 100644
--- a/pkgs/by-name/po/pololu-jrk-g2-software/package.nix
+++ b/pkgs/by-name/po/pololu-jrk-g2-software/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "pololu";
     repo = "pololu-jrk-g2-software";
-    rev = "refs/tags/${finalAttrs.version}";
+    tag = finalAttrs.version;
     hash = "sha256-CNXExdA0hKfZFCgLHQ7uNWwpHKggewwdb5shnFjM5L4=";
   };
 
