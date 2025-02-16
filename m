From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-latest-unwrapped: 133.0 -> 135.0
Date: Sun, 16 Feb 2025 00:01:00 +0000
Message-ID: <382444.patch.6657ba0d4101@nixpkgs.nixlore.dev>
In-Reply-To: <382444@nixpkgs.nixlore.dev>
References: <382444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382444/commits/6657ba0d4101e24e45a0f548a31811066ef5be0d
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.thunderbird.net/en-US/thunderbird/134.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-04/

https://www.thunderbird.net/en-US/thunderbird/135.0/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-11/

Fixes: CVE-2025-50336, CVE-2025-0237, CVE-2025-0238, CVE-2025-0239,
  CVE-2025-0240, CVE-2025-0241, CVE-2025-0242, CVE-2025-0243,
  CVE-2025-0247, CVE-2025-1009, CVE-2025-1010, CVE-2025-1018,
  CVE-2025-1011, CVE-2025-1012, CVE-2025-1019, CVE-2025-1013,
  CVE-2025-1014, CVE-2025-0510, CVE-2025-1016, CVE-2025-1017,
  CVE-2025-1020
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 5929d9800110..38772ce5a873 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -86,8 +86,8 @@ rec {
   thunderbird = thunderbird-esr;
 
   thunderbird-latest = common {
-    version = "133.0";
-    sha512 = "8cf8973964cabdc7fafe83d1dfd4f9fbfd340638b1f3d396a98059c00650549b0f4a7bfc486a294b2966136266d4524d6c825a6ee344cd753ac2f7ab412cbc96";
+    version = "135.0";
+    sha512 = "sha512-xcfFKYIp/KbEbfMoa3ooN3tEiFhxdCrpR9JHvnBVwLS8ZEUU2RaNtaBKiaGEf4i3v+/4hzZTSs1GDjGRU7IWLA==";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-latest";
