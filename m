From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: add CVE-2024-9680 as a known vulnerability
Date: Wed, 09 Oct 2024 23:46:43 +0000
Message-ID: <347621.patch.e96cdbf9d53c@nixpkgs.nixlore.dev>
In-Reply-To: <347621@nixpkgs.nixlore.dev>
References: <347621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347621/commits/e96cdbf9d53ccb45bf04498c914b5da29a7f0ba6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit b119e084e6d09367fe4fe84f4f384be90cbb6421)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 20bc461ec262..705f85baac97 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -56,6 +56,9 @@
     maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
     license = lib.licenses.mpl20;
     mainProgram = "floorp";
+    knownVulnerabilities = [
+      "CVE-2024-9680"
+    ];
   };
   tests = [ nixosTests.floorp ];
 }).override {
