From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox-esr-128-unwrapped: 128.7.0esr -> 128.8.0esr
Date: Mon, 03 Mar 2025 22:18:50 +0000
Message-ID: <386854.patch.ef01b05b9eb6@nixpkgs.nixlore.dev>
In-Reply-To: <386854@nixpkgs.nixlore.dev>
References: <386854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386854/commits/ef01b05b9eb6c3dcc167670bb483aa79ecd6ca61
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mozilla.org/en-US/firefox/128.8.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-16/

Fixes: CVE-2024-43097, CVE-2025-1930, CVE-2025-1931, CVE-2025-1932,
       CVE-2025-1933, CVE-2025-1934, CVE-2025-1935, CVE-2025-1936,
       CVE-2025-1937, CVE-2025-1938
---
 .../networking/browsers/firefox/packages/firefox-esr-128.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
index 9d066ed8bbc0..cc17aa42aedc 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
@@ -9,11 +9,11 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "128.7.0esr";
+  version = "128.8.0esr";
   applicationName = "Firefox ESR";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "26f9661b395b85a44b42bd72ef1ad976c614216c68f6c2dd834d0ac8b84b9c9f398b8ac550a47396995d96e6bb5fa9a50064d7f2f526bddd45aed5039ef131b8";
+    sha512 = "7c0ef22bc14d4fa248cbae14d629174c9c967f891f4525f609760595f5a108aedf7dd804d1b63b97ec268613fa98378f4742a9b6ab562454351cf21175fdb802";
   };
 
   meta = {
