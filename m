From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] thunderbird-latest-unwrapped: 132.0.1 -> 133.0
Date: Tue, 10 Dec 2024 02:43:52 +0000
Message-ID: <363791.patch.b9267c0556cc@nixpkgs.nixlore.dev>
In-Reply-To: <363791@nixpkgs.nixlore.dev>
References: <363791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363791/commits/b9267c0556cc8134abb82531432735b2668fa843
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.thunderbird.net/en-US/thunderbird/133.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2024-67/

Fixes: CVE-2024-11691, CVE-2024-11692, CVE-2024-11701, CVE-2024-11702,
       CVE-2024-11694, CVE-2024-11695, CVE-2024-11696, CVE-2024-11697,
       CVE-2024-11704, CVE-2024-11698, CVE-2024-11705, CVE-2024-11706,
       CVE-2024-11708, CVE-2024-11699
(cherry picked from commit b5b6587eae9dd314543b36f3c0acebad6acec13f)
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 25f78dbd3dcb..60683174425b 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -57,8 +57,8 @@ in rec {
   thunderbird = thunderbird-esr;
 
   thunderbird-latest = common {
-    version = "132.0.1";
-    sha512 = "ff2ff1344c3ab6594fba2e03d3f0548221934b94972819cfb6de9cea0bf9bac4ec67d14e7c6b9ae854ecdbc472b814a5f6f7204a9ce71ddac6167ff536a6276a";
+    version = "133.0";
+    sha512 = "8cf8973964cabdc7fafe83d1dfd4f9fbfd340638b1f3d396a98059c00650549b0f4a7bfc486a294b2966136266d4524d6c825a6ee344cd753ac2f7ab412cbc96";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-latest";
