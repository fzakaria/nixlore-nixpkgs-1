From: "ardishco-the-great" <ardishco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vinegar: removed wine-loader-prefer-winedllpatch.patch
Date: Fri, 16 Feb 2024 12:15:28 +0000
Message-ID: <289265.patch.5a810307b2ff@nixpkgs.nixlore.dev>
In-Reply-To: <289265@nixpkgs.nixlore.dev>
References: <289265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289265/commits/5a810307b2ffab6120f1583d29a6ec449dea2dcd
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 1740c3aa9d08..9873d6b5d187 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -28,11 +28,6 @@ let
           url = "https://raw.githubusercontent.com/flathub/org.vinegarhq.Vinegar/e24cb9dfa996bcfeaa46504c0375660fe271148d/patches/wine/mouselock.patch";
           hash = "sha256-0AGA4AQbxTL5BGVbm072moav7xVA3zpotYqM8pcEDa4=";
         })
-        (fetchpatch {
-          name = "vinegar-wine-loader-prefer-winedllpath.patch";
-          url = "https://raw.githubusercontent.com/flathub/org.vinegarhq.Vinegar/e24cb9dfa996bcfeaa46504c0375660fe271148d/patches/wine/loader-prefer-winedllpath.patch";
-          hash = "sha256-KscGMMSmjnQEBjNSHECw9VCX2H6z7fKxrqxEfElGwJQ=";
-        })
       ];
   });
 in
