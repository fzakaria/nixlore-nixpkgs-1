From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] firefox-esr-128-unwrapped: 128.7.0esr -> 128.8.0esr
Date: Wed, 05 Mar 2025 01:01:14 +0000
Message-ID: <387145.patch.bc6ee30e1823@nixpkgs.nixlore.dev>
In-Reply-To: <387145@nixpkgs.nixlore.dev>
References: <387145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387145/commits/bc6ee30e1823221570ec895b9e4ac94c62d747de
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mozilla.org/en-US/firefox/128.8.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-16/

Fixes: CVE-2024-43097, CVE-2025-1930, CVE-2025-1931, CVE-2025-1932,
       CVE-2025-1933, CVE-2025-1934, CVE-2025-1935, CVE-2025-1936,
       CVE-2025-1937, CVE-2025-1938

(cherry picked from commit ef01b05b9eb6c3dcc167670bb483aa79ecd6ca61)
---
 .../networking/browsers/firefox/packages/firefox-esr-128.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
index 8a36a7d33663..ca02c62d94fe 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox-esr-128.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "128.7.0esr";
+  version = "128.8.0esr";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "26f9661b395b85a44b42bd72ef1ad976c614216c68f6c2dd834d0ac8b84b9c9f398b8ac550a47396995d96e6bb5fa9a50064d7f2f526bddd45aed5039ef131b8";
+    sha512 = "7c0ef22bc14d4fa248cbae14d629174c9c967f891f4525f609760595f5a108aedf7dd804d1b63b97ec268613fa98378f4742a9b6ab562454351cf21175fdb802";
   };
 
   meta = {
