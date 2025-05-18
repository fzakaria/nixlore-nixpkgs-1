From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-esr: 128.10.0esr -> 128.10.1esr Release-notes: https://www.mozilla.org/en-US/firefox/128.10.1/releasenotes/ Security-advisory: https://www.mozilla.org/en-US/security/advisories/mfsa2025-37/ Fixes: CVE-2025-4920, CVE-2025-4921
Date: Sun, 18 May 2025 22:34:33 +0000
Message-ID: <408533.patch.43c7f679f427@nixpkgs.nixlore.dev>
In-Reply-To: <408533@nixpkgs.nixlore.dev>
References: <408533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408533/commits/43c7f679f42705e4adcdb97b4f490031145e1b8b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 626cea8f4e19e7613c796a63ac55b0cb3308722c)
---
 .../networking/browsers/firefox/packages/firefox-esr-128.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
index b04adf6578fb..d107e409275c 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "128.10.0esr";
+  version = "128.10.1esr";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "c0f349cba626e6ec16ff0b52b7d21e05681acd1377fd1111992860f8079373f631ff997d833a3596c72a6d8c6e4f1d051927fa719f1d37a72553dcbd5348659c";
+    sha512 = "6e7363d8cbecda1cedaf534ac10dc046b5f515399ec754492357e8a558c61ee3389f7bb90aa929dbcb4d6eba041ae1e778a0a8f90aa1e1f939eea517333b6c45";
   };
 
   meta = {
