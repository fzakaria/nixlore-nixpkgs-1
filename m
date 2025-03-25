From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] flock: add homepage
Date: Tue, 25 Mar 2025 10:30:05 +0000
Message-ID: <393043.patch.df5565f1c809@nixpkgs.nixlore.dev>
In-Reply-To: <393043@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043/commits/df5565f1c809e038eaaee45826c8b70ef82409ca
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flock/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flock/package.nix b/pkgs/by-name/fl/flock/package.nix
index bb174cf5e01f..c571f076bb16 100644
--- a/pkgs/by-name/fl/flock/package.nix
+++ b/pkgs/by-name/fl/flock/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Cross-platform version of flock(1)";
+    homepage = "https://github.com/discoteq/flock";
     maintainers = with maintainers; [ matthewbauer ];
     mainProgram = "flock";
     platforms = platforms.all;
