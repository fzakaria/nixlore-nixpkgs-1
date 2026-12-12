From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.35 -> 2.2.40
Date: Sat, 12 Dec 2026 09:47:27 +0000
Message-ID: <601222.patch.0942e48c4f61@nixpkgs.nixlore.dev>
In-Reply-To: <601222@nixpkgs.nixlore.dev>
References: <601222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601222/commits/0942e48c4f61bd7d81c1eaa601e06cc40d70ce78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c17416e93809f42d91296aff2b98ed2f611e750)
---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 96e5dfb09008..be53174529dd 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.35";
+  version = "2.2.40";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-3CrjIGuKv5yHIC/VN+xHTfzo3xVqmrslgefmuQWR63Y=";
+      hash = "sha256-te5dugwyyVfxZDV8whk091b2+x460ugEGJyi+0TfhCk=";
     };
 
   patches = [
