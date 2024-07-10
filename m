From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_23: 2.23.2 -> 2.23.3
Date: Wed, 10 Jul 2024 19:06:45 +0000
Message-ID: <326163.patch.6eaf3634a8bd@nixpkgs.nixlore.dev>
In-Reply-To: <326163@nixpkgs.nixlore.dev>
References: <326163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326163/commits/6eaf3634a8bdcbc76ce7836d9bf2388378dd7505
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix/compare/2.23.2...2.23.3
---
 pkgs/tools/package-management/nix/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 499a1bc352af..440bc678e7a9 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -177,17 +177,9 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_23 = common {
-    version = "2.23.2";
-    hash = "sha256-NH1G4GGHXU4pnQWI9X/gs7r97GO0i4tJFjoaIxl0FaQ=";
+    version = "2.23.3";
+    hash = "sha256-lAoLGVIhRFrfgv7wcyduEkyc83QKrtsfsq4of+WrBeg=";
     self_attribute_name = "nix_2_23";
-    patches = [
-     # fixes regression in nix-prefetch-url
-     # https://github.com/NixOS/nix/pull/11052
-     (fetchpatch {
-       url = "https://github.com/NixOS/nix/commit/73f3179954ef8db5c8774c79272dd1215fe6f5c2.patch";
-       sha256 = "sha256-d/rBOONZGxOFRUPltH7z0OSYRqKbS/ZwZl/DaIXygC0=";
-     })
-    ];
   };
 
   git = common rec {
