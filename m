From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ppdeep: 20200505 -> 20250622
Date: Tue, 24 Jun 2025 01:26:37 +0000
Message-ID: <419424.patch.924c52cc2326@nixpkgs.nixlore.dev>
In-Reply-To: <419424@nixpkgs.nixlore.dev>
References: <419424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419424/commits/924c52cc23269410addc5d86e82a1514f105f14e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index 9685a656480c..373283670560 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "ppdeep";
-  version = "20200505";
+  version = "20250622";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1zx1h0ff0wjjkgd0dzjv31i6ag09jw2p9vcssc1iplp60awlpixc";
+    sha256 = "sha256-QKEcNp8B+K5eE+2DOvfkMMIl9Y+gS3dlGqSWgeQe1Gw=";
   };
 
   # Project has no tests
