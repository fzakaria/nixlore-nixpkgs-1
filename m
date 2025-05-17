From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbench: mark as broken
Date: Sat, 17 May 2025 13:25:19 +0000
Message-ID: <407955.patch.edbd478b0a8f@nixpkgs.nixlore.dev>
In-Reply-To: <407955@nixpkgs.nixlore.dev>
References: <407955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407955/commits/edbd478b0a8f650da8d03224887a6045181765b9
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbench/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/db/dbench/package.nix b/pkgs/by-name/db/dbench/package.nix
index 456d99a66939..5641b7458c11 100644
--- a/pkgs/by-name/db/dbench/package.nix
+++ b/pkgs/by-name/db/dbench/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    broken = true;
     description = "Filesystem benchmark tool based on load patterns";
     mainProgram = "dbench";
     homepage = "https://dbench.samba.org/";
