From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] pulumi: update meta
Date: Sun, 16 Feb 2025 15:44:14 +0000
Message-ID: <382594.patch.d7f4e399bfff@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594/commits/d7f4e399bfffc7b3602c1c7e5d3fa3bfe90d6865
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index 35322aeafa46..18ed550fca93 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -147,11 +147,11 @@ buildGo122Module rec {
   };
 
   meta = {
-    homepage = "https://pulumi.io/";
+    homepage = "https://www.pulumi.com";
     description = "Pulumi is a cloud development platform that makes creating cloud programs easy and productive";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
+    mainProgram = "pulumi";
     maintainers = with lib.maintainers; [
       trundle
       veehaitch
