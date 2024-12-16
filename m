From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gamescope: add myself as maintainer
Date: Mon, 16 Dec 2024 21:49:32 +0000
Message-ID: <365703.patch.fbfc522cb84c@nixpkgs.nixlore.dev>
In-Reply-To: <365703@nixpkgs.nixlore.dev>
References: <365703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365703/commits/fbfc522cb84cce548ad4bdf06171db44d8090451
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamescope/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 998711b40e54..6755e603163f 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -186,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
       Scrumplex
       zhaofengli
       k900
+      Gliczy
     ];
     platforms = lib.platforms.linux;
     mainProgram = "gamescope";
