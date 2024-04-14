From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sev-snp-measure: add executable output
Date: Sun, 14 Apr 2024 08:19:20 +0000
Message-ID: <303984.patch.16e24f645b60@nixpkgs.nixlore.dev>
In-Reply-To: <303984@nixpkgs.nixlore.dev>
References: <303984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303984/commits/16e24f645b60e0057936c350929d821aecdeb745
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2783826e5b9..3161669e4d1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24471,6 +24471,8 @@ with pkgs;
 
   serf = callPackage ../development/libraries/serf { };
 
+  sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
+
   sfsexp = callPackage ../development/libraries/sfsexp { };
 
   shhmsg = callPackage ../development/libraries/shhmsg { };
