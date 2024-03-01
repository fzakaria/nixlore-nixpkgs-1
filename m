From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] floorp: add meta.mainProgram
Date: Fri, 01 Mar 2024 19:24:37 +0000
Message-ID: <292640.patch.0638f0d3350c@nixpkgs.nixlore.dev>
In-Reply-To: <292640@nixpkgs.nixlore.dev>
References: <292640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292640/commits/0638f0d3350ce22a2ff418413ad09a11f6c31f27
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit edd5e08ac4e13cb9f2fc6e3c055e361601af50f3)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 4b8757eb662e..758730bfc407 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -41,6 +41,7 @@
                                            # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
+    mainProgram = "floorp";
   };
   tests = [ nixosTests.floorp ];
 }).override {
