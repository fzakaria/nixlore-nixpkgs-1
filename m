From: "emattiza" <emattiza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otel-cli: 0.4.1 -> 0.4.4
Date: Tue, 12 Mar 2024 22:27:13 +0000
Message-ID: <295441.patch.ad07b9ff9a03@nixpkgs.nixlore.dev>
In-Reply-To: <295441@nixpkgs.nixlore.dev>
References: <295441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295441/commits/ad07b9ff9a03af11b2e49c5756fe0dec9897c15f
X-GitHub-Login: emattiza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updates otel-cli from 0.4.1 to 0.4.4
see https://github.com/equinix-labs/otel-cli/releases/tag/v0.4.4 for
changelog and release details
---
 pkgs/tools/misc/otel-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
index de35952f184a..1330188a3ee4 100644
--- a/pkgs/tools/misc/otel-cli/default.nix
+++ b/pkgs/tools/misc/otel-cli/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "otel-cli";
-  version = "0.4.1";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "equinix-labs";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-kOTReHG7byOqKsaVrXXNq9DAyawTz4hUeR4Q5lJKmiM=";
+    hash = "sha256-XVhnDtt2FhYgfGWDPFkneZTboeHGaIbiF5YdHoqB8N8=";
   };
 
   vendorHash = "sha256-HwbEqWtOqiTe5Z/MtMAs63Lzvll/vgmbCpMTREXgtXA=";
