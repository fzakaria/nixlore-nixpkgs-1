From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik-certs-dumper: 2.8.3 -> 2.9.1
Date: Sat, 09 Nov 2024 09:33:59 +0000
Message-ID: <354730.patch.251b27056647@nixpkgs.nixlore.dev>
In-Reply-To: <354730@nixpkgs.nixlore.dev>
References: <354730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354730/commits/251b27056647476213257789c5477088b1030e99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/traefik-certs-dumper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/traefik-certs-dumper/default.nix b/pkgs/tools/misc/traefik-certs-dumper/default.nix
index 60cc47969afa..0fc066d04001 100644
--- a/pkgs/tools/misc/traefik-certs-dumper/default.nix
+++ b/pkgs/tools/misc/traefik-certs-dumper/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "traefik-certs-dumper";
-  version = "2.8.3";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "ldez";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-dSVtowebmDA0X/PtLKktvb1+FhQ+evMoxFBXIXqZujw=";
+    sha256 = "sha256-ezZ1/hx3BpCPXTo6d+EUAjYgkPLJ6SPweWYihuvr+zo=";
   };
 
-  vendorHash = "sha256-a23kTtjIaMYs3+S9rYZ6ttyCyyK6Wm2wUZQw+In/hG4=";
+  vendorHash = "sha256-/JZvxPR2Faf/cgV+cMCSlrjTuvQw3TNjXRbQeB2nxNQ=";
   excludedPackages = "integrationtest";
 
   meta = with lib; {
