From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] firefox-unwrapped: 125.0 -> 125.0.1
Date: Wed, 17 Apr 2024 09:32:37 +0000
Message-ID: <304756.patch.283867bd9ac8@nixpkgs.nixlore.dev>
In-Reply-To: <304756@nixpkgs.nixlore.dev>
References: <304756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304756/commits/283867bd9ac846d5051905c408aa5a8fd3163837
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mozilla.org/en-US/firefox/125.0.1/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2024-18/

Fixes: CVE-2024-3852, CVE-2024-3853, CVE-2024-3854, CVE-2024-3855,
       CVE-2024-3856, CVE-2024-3857, CVE-2024-3858, CVE-2024-3859,
       CVE-2024-3860, CVE-2024-3861, CVE-2024-3862, CVE-2024-3863,
       CVE-2024-3302, CVE-2024-3864, CVE-2024-3865
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index c468c693bd3d..32a5fd905568 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -3,10 +3,10 @@
 {
   firefox = buildMozillaMach rec {
     pname = "firefox";
-    version = "125.0";
+    version = "125.0.1";
     src = fetchurl {
       url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-      sha512 = "c520070e5a8872f3df4f5e35b9a605eef95f61254f6242040f02b2b68d6c8eef993885a18144353326a7488ac27115fa4ad2ef5615885e5155ab3f8194a61977";
+      sha512 = "6f2f336de8b0ec9cb19ba20c909407b7b88c0319ee3b2f1f3429133516b0c45b4c7846f287985a0cdb9f34acc7d5378ed14fb48e26bef113c8ac360501a30c4d";
     };
 
     extraPatches = [
