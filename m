From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harec: 0.24.2 -> 0.24.2-rc2
Date: Wed, 07 Aug 2024 07:14:41 +0000
Message-ID: <332928.patch.eaff9c8031c3@nixpkgs.nixlore.dev>
In-Reply-To: <332928@nixpkgs.nixlore.dev>
References: <332928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332928/commits/eaff9c8031c397c4d98fa398c2c32a06d8732389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harec/package.nix b/pkgs/by-name/ha/harec/package.nix
index 692ea76cb89e..14019a4286fa 100644
--- a/pkgs/by-name/ha/harec/package.nix
+++ b/pkgs/by-name/ha/harec/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harec";
-  version = "0.24.2";
+  version = "0.24.2-rc2";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "harec";
     rev = finalAttrs.version;
-    hash = "sha256-YCUBdPYr/44stW9k54QoUEhNkti6ULJkVBphx7xhmKo=";
+    hash = "sha256-unBegjmPamTsxnrjSbH/4eaeM1Tb54rWBSi3E8mkrjs=";
   };
 
   nativeBuildInputs = [ qbe ];
