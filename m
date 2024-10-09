From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] floorp: add CVE-2024-9680 as a known vulnerability
Date: Wed, 09 Oct 2024 21:07:37 +0000
Message-ID: <347601.patch.b119e084e6d0@nixpkgs.nixlore.dev>
In-Reply-To: <347601@nixpkgs.nixlore.dev>
References: <347601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347601/commits/b119e084e6d09367fe4fe84f4f384be90cbb6421
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/networking/browsers/floorp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 08a45eddd14f..66303b7cceff 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -57,6 +57,9 @@
       maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
       license = lib.licenses.mpl20;
       mainProgram = "floorp";
+      knownVulnerabilities = [
+        "CVE-2024-9680"
+      ];
     };
     tests = [ nixosTests.floorp ];
   }).override
