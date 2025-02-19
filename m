From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2025-02-02 -> 0-unstable-2025-02-16
Date: Wed, 19 Feb 2025 22:02:58 +0000
Message-ID: <383488.patch.1ba73f22dffd@nixpkgs.nixlore.dev>
In-Reply-To: <383488@nixpkgs.nixlore.dev>
References: <383488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383488/commits/1ba73f22dffd49920ca4949c5b9f7f2306f28412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index a6e8d1b0e110..b65b357de558 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2025-02-02";
+  version = "0-unstable-2025-02-16";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "14f348fe83cfd42a6402856d3d15a1866b157996";
-    hash = "sha256-IHOEpVykX1416wQBqymFgYHA8AnNH9mfUU53IkVVs6Y=";
+    rev = "6a9e1e2913c85edc21f4554b49089668f19cc924";
+    hash = "sha256-Lb7IawTn/JKm/UF8ArwYalJGzX0yZwhKden5e2TlBeI=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
