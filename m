From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox-esr-128-unwrapped: 128.6.0esr -> 128.7.0esr
Date: Wed, 05 Feb 2025 17:55:45 +0000
Message-ID: <379665.patch.b1015d8b9ed4@nixpkgs.nixlore.dev>
In-Reply-To: <379665@nixpkgs.nixlore.dev>
References: <379665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379665/commits/b1015d8b9ed465f88081d14764ff2124d53b752a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mozilla.org/en-US/firefox/128.7.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-09/

Fixes: CVE-2025-1009, CVE-2025-1010, CVE-2025-1011, CVE-2025-1012,
       CVE-2024-11074, CVE-2025-1013, CVE-2025-1014, CVE-2025-1016,
       CVE-2025-1017
(cherry picked from commit aeeac9c7efbafb06c5cdecb697150ca786b9757f)
---
 .../networking/browsers/firefox/packages/firefox-esr-128.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
index 839ca813cdd4..8a36a7d33663 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "128.6.0esr";
+  version = "128.7.0esr";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "49bce966e062766861712bd65cca46a438b339fe31598f69e4fe64da78ef6f8b4581c1d502341ef1c032aafaab2f4f88e69cb93a0b845ba7173fec277ae695b5";
+    sha512 = "26f9661b395b85a44b42bd72ef1ad976c614216c68f6c2dd834d0ac8b84b9c9f398b8ac550a47396995d96e6bb5fa9a50064d7f2f526bddd45aed5039ef131b8";
   };
 
   meta = {
