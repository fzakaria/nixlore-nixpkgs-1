From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] asleap: add meta.platforms
Date: Tue, 05 Nov 2024 18:11:50 +0000
Message-ID: <353881.patch.28e733683434@nixpkgs.nixlore.dev>
In-Reply-To: <353881@nixpkgs.nixlore.dev>
References: <353881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353881/commits/28e7336834348bc6e5d89f06e0b40f346666560d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has linux only headers, marking that as the only platform.

(cherry picked from commit 29145be6a7900733f43b8dc219f4b755603a1018)
---
 pkgs/tools/networking/asleap/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/asleap/default.nix b/pkgs/tools/networking/asleap/default.nix
index a090dc97eece..d488537665b6 100644
--- a/pkgs/tools/networking/asleap/default.nix
+++ b/pkgs/tools/networking/asleap/default.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation {
     description = "Recovers weak LEAP and PPTP passwords";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ pyrox0 ];
+    platforms = lib.platforms.linux;
   };
 }
