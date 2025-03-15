From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] librewolf: add fpletz to maintainers
Date: Sat, 15 Mar 2025 12:44:48 +0000
Message-ID: <390122.patch.26ccf9b0aae5@nixpkgs.nixlore.dev>
In-Reply-To: <390122@nixpkgs.nixlore.dev>
References: <390122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390122/commits/26ccf9b0aae53cd3b35b3fc47cbb768df2a7156a
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 04ebc42c3551a2785af94cb54f9337726f877ead)
---
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 916ecae73e18..faa515cfcdcb 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -31,6 +31,7 @@ in
     maintainers = with lib.maintainers; [
       squalus
       dwrege
+      fpletz
     ];
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
