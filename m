From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] chocolate-doom: add mainProgram
Date: Tue, 03 Dec 2024 10:18:18 +0000
Message-ID: <361411.patch.347fc7fa44ae@nixpkgs.nixlore.dev>
In-Reply-To: <361411@nixpkgs.nixlore.dev>
References: <361411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361411/commits/347fc7fa44ae906698ee4e313cc072184ef4e642
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chocolate-doom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chocolate-doom/package.nix b/pkgs/by-name/ch/chocolate-doom/package.nix
index b8e7580e0db9..91dbc686f47e 100644
--- a/pkgs/by-name/ch/chocolate-doom/package.nix
+++ b/pkgs/by-name/ch/chocolate-doom/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://www.chocolate-doom.org";
     description = "Doom source port that accurately reproduces the experience of Doom as it was played in the 1990s";
+    mainProgram = "chocolate-doom";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     hydraPlatforms = lib.platforms.linux; # darwin times out
