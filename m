From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thunderbird-128-unwrapped: 128.7.1esr -> 128.8.0esr
Date: Tue, 11 Mar 2025 13:31:31 +0000
Message-ID: <388975.patch.ae1677955849@nixpkgs.nixlore.dev>
In-Reply-To: <388975@nixpkgs.nixlore.dev>
References: <388975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388975/commits/ae1677955849e980ec75126b95befd36737a50de
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.thunderbird.net/en-US/thunderbird/128.8.0esr/releasenotes/
https://www.mozilla.org/en-US/security/advisories/mfsa2025-18/

Fixes: CVE-2025-26696, CVE-2025-26695, CVE-2024-43097, CVE-2025-1930,
       CVE-2025-1931, CVE-2025-1932, CVE-2025-1933, CVE-2025-1934,
       CVE-2025-1935, CVE-2025-1936, CVE-2025-1937, CVE-2025-1938
---
 .../networking/mailreaders/thunderbird/packages.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 8162e7e220e6..ab4f0041d465 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -100,8 +100,8 @@ rec {
   thunderbird-128 = common {
     applicationName = "Thunderbird ESR";
 
-    version = "128.7.1esr";
-    sha512 = "3f84e1f1a83379da1f154b66dbb5f941d04548ad017aab32aa9520f4315edb524e3754ac1fe9a7ae27f7aa33e2881c6783f11ccc53cda713f107760b7d880667";
+    version = "128.8.0esr";
+    sha512 = "a6ccdf5a067a1f908246885b22a1dadc66f4667d4ac74d1c1867c88a70b194c508e8d9e139f357ebc1d344f032fdc9b75c365fe49937d2463d7bd61b85ef86d1";
 
     updateScript = callPackage ./update.nix {
       attrPath = "thunderbirdPackages.thunderbird-128";
