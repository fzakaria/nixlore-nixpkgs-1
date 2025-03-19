From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add wrbbz
Date: Wed, 19 Mar 2025 08:01:00 +0000
Message-ID: <391215.patch.bd5d6c3444c3@nixpkgs.nixlore.dev>
In-Reply-To: <391215@nixpkgs.nixlore.dev>
References: <391215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391215/commits/bd5d6c3444c3b489685d7d8fe4ba1b1171120e74
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 11 +++++++++++
 pkgs/tools/admin/pulumi-bin/default.nix |  1 +
 2 files changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ac3341e5c508..96adc89b7b74 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25726,6 +25726,17 @@
     github = "wraithm";
     githubId = 1512913;
   };
+  wrbbz = {
+    name = "Arsenii Zorin";
+    email = "me@wrb.bz";
+    github = "wrbbz";
+    githubId = 14261606;
+    keys = [
+      { fingerprint = "3724 B33B 0B85 F067 814C  DA30 FC77 0786 0149 E41E"; }
+      { fingerprint = "A18D 996A D48C 10E8 B985  A219 B43D 995D 2501 1DFA"; }
+      { fingerprint = "34DB 8D31 F782 2B61 FF06  9503 8B5C 43DC 9105 2999"; }
+    ];
+  };
   wrmilling = {
     name = "Winston R. Milling";
     email = "Winston@Milli.ng";
diff --git a/pkgs/tools/admin/pulumi-bin/default.nix b/pkgs/tools/admin/pulumi-bin/default.nix
index 5c152d4d008c..ea28dcbeb7d3 100644
--- a/pkgs/tools/admin/pulumi-bin/default.nix
+++ b/pkgs/tools/admin/pulumi-bin/default.nix
@@ -37,6 +37,7 @@ in stdenv.mkDerivation {
       peterromfeldhk
       jlesquembre
       cpcloud
+      wrbbz
     ];
     hydraPlatforms = [ ]; # Hydra fails with "Output limit exceeded"
   };
