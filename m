From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] skawarePackages.skalibs: 2.14.3.0 -> 2.14.4.0
Date: Tue, 27 May 2025 22:47:30 +0000
Message-ID: <411560.patch.b784522f3865@nixpkgs.nixlore.dev>
In-Reply-To: <411560@nixpkgs.nixlore.dev>
References: <411560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411560/commits/b784522f3865de84b47cf98675c1b713c85c51dc
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/skalibs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/skalibs/default.nix b/pkgs/development/skaware-packages/skalibs/default.nix
index 0f8bfe664c31..fec66a095ce1 100644
--- a/pkgs/development/skaware-packages/skalibs/default.nix
+++ b/pkgs/development/skaware-packages/skalibs/default.nix
@@ -7,8 +7,8 @@
 
 skawarePackages.buildPackage {
   pname = "skalibs";
-  version = "2.14.3.0";
-  sha256 = "sha256-oUqlWMmwmwYvoWrOxiOyyPk9afXLpNB/bQxYkTBmxCc=";
+  version = "2.14.4.0";
+  sha256 = "sha256-DmJiYYSMySBzj5L9UKJMFLIeMDBt/tl7hDU2n0uuAKU=";
 
   description = "Set of general-purpose C programming libraries";
 
