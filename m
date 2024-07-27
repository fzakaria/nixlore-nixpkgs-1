From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvpx_1_8: mark with knownVulnerabilities
Date: Sat, 27 Jul 2024 12:27:57 +0000
Message-ID: <330403.patch.7c89876f0aed@nixpkgs.nixlore.dev>
In-Reply-To: <330403@nixpkgs.nixlore.dev>
References: <330403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330403/commits/7c89876f0aedf3caff1665a1375554315f44b0e4
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CVE-2023-6349
CVE-2023-44488
CVE-2024-5197
---
 pkgs/development/libraries/libvpx/1_8.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libvpx/1_8.nix b/pkgs/development/libraries/libvpx/1_8.nix
index 643dcb4d8f40..bfbee3ccbbbb 100644
--- a/pkgs/development/libraries/libvpx/1_8.nix
+++ b/pkgs/development/libraries/libvpx/1_8.nix
@@ -181,5 +181,10 @@ stdenv.mkDerivation rec {
     license     = licenses.bsd3;
     maintainers = with maintainers; [ codyopel ];
     platforms   = platforms.all;
+    knownVulnerabilities = [
+      "CVE-2023-6349"
+      "CVE-2023-44488"
+      "CVE-2024-5197"
+    ];
   };
 }
