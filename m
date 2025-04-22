From: "ed9w2in6" <22890124+ed9w2in6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mas: 1.9.0 -> 2.1.0
Date: Tue, 22 Apr 2025 06:01:10 +0000
Message-ID: <400745.patch.98b84f8831a9@nixpkgs.nixlore.dev>
In-Reply-To: <400745@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745/commits/98b84f8831a913149936f2dbd155b261f3e7c341
X-GitHub-Login: ed9w2in6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade from the 1.9.0 release to 2.1.0 release

Latest release as of [2025-APR-22]
ref: https://github.com/mas-cli/mas/releases
---
 pkgs/by-name/ma/mas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 0e7ae52d119c..314c56384c12 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -3,18 +3,18 @@
   pkgs,
   fetchFromGitHub,
   fetchurl,
-  version ? "1.9.0",
+  version ? "2.1.0",
   repoRev ? "v${version}",
   repoSrc ? fetchFromGitHub {
     owner = "mas-cli";
     repo = "mas";
     rev = repoRev;
-    hash = "sha256-2Hvz1616cYItsgUK/FI0/s0f+GJ1qI2ZfEVLmw6iqdk=";
+    hash = "sha256-zBfh7uI840wDVYhABtaj3R0jHBevMDCMDpDnWURpXYg=";
     name = "mas-${version}-source";
   },
   releaseSrc ? fetchurl {
     url = "https://github.com/mas-cli/mas/releases/download/${repoRev}/mas-${version}.pkg";
-    hash = "sha256-MiSrCHLby3diTAzDPCYX1ZwdmzcHwOx/UJuWrlRJe54=";
+    hash = "sha256-pT8W/ZdNP7Fv5nyTX9vKbTa2jIk3THN1HVCmuEIibfc=";
     name = "mas-${version}.pkg";
   },
   enableSwiftDylibFix ? false,
