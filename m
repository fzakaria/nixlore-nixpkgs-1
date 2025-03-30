From: "qvalentin" <36446499+qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] spliit: add changelog link
Date: Sun, 30 Mar 2025 14:08:33 +0000
Message-ID: <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/3a650273c41ee34e636a42e6c66d96c8d1167965
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: dotlambda <github@dotlambda.de>
---
 pkgs/by-name/sp/spliit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index 05bc3ce78623..d67241c12a03 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -66,10 +66,11 @@ buildNpmPackage rec {
   ];
 
   passthru.tests = {
-    spliit = nixosTests.spliit;
+    inherit (nixosTests) spliit;
   };
 
   meta = {
+    changelog = "https://github.com/spliit-app/spliit/releases/tag/${src.tag}";
     description = "Web UI for sharing expenses with your friends and family, a free and Open Source Alternative to Splitwise";
     homepage = "https://spliit.app/";
     license = lib.licenses.mit;
