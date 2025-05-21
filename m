From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] firefox-unwrapped: 138.0.3 -> 138.0.4
Date: Wed, 21 May 2025 16:47:42 +0000
Message-ID: <409481.patch.e6c8bfb62b55@nixpkgs.nixlore.dev>
In-Reply-To: <409481@nixpkgs.nixlore.dev>
References: <409481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409481/commits/e6c8bfb62b5598fcb141c41fcd7e364d02400ecf
X-GitHub-Login: TheTaoOfSu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release-notes: https://www.mozilla.org/en-US/firefox/138.0.4/releasenotes/
Security-advisory: https://www.mozilla.org/en-US/security/advisories/mfsa2025-36/
Fixes: CVE-2025-4920, CVE-2025-4921
(cherry picked from commit 8d9cdf2f6c0c16cba869d5dd093dcec2d014e1c7)
---
 .../networking/browsers/firefox/packages/firefox.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 1511870a6dc6..7e728b48ad45 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "138.0.3";
+  version = "138.0.4";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "0f1c8ee05bec465b55429c18d788856574c5b2e31d911f15f76d31c00de84d8b8681961799c4101cd1540bd228afd201a4b59fd7c9a88918695040965b9dc0f1";
+    sha512 = "64d80456da8df27d7eeed7eb20c35fcf213bc948eb48739b6101e2c476ea9a9133da928477a79683c96c160f8d53bed52be487f01a8d29e38d39071f12676806";
   };
 
   meta = {
