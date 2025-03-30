From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] octavePackages.ltfat: mark as broken
Date: Sun, 30 Mar 2025 01:13:48 +0000
Message-ID: <394495.patch.034467457dba@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495/commits/034467457dba4ea6f77847f04d08a2721484a3ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/ltfat/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/octave-modules/ltfat/default.nix b/pkgs/development/octave-modules/ltfat/default.nix
index b0fb531549ba..198cb4ee43f2 100644
--- a/pkgs/development/octave-modules/ltfat/default.nix
+++ b/pkgs/development/octave-modules/ltfat/default.nix
@@ -46,5 +46,7 @@ buildOctavePackage rec {
       Gabor and wavelet transforms along with routines for constructing windows
       (filter prototypes) and routines for manipulating coefficients.
     '';
+    # https://github.com/ltfat/ltfat/issues/203
+    broken = true;
   };
 }
