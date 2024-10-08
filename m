From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] azure-cli-extensions.workloads: 1.1.0b2 -> 1.1.0b3
Date: Tue, 08 Oct 2024 06:55:01 +0000
Message-ID: <347241.patch.4d30e3caa053@nixpkgs.nixlore.dev>
In-Reply-To: <347241@nixpkgs.nixlore.dev>
References: <347241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347241/commits/4d30e3caa053bbdb925c3f39382b252344dbf0c4
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/az/azure-cli/extensions-generated.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-generated.nix b/pkgs/by-name/az/azure-cli/extensions-generated.nix
index 348105f2ed14..9dbfdb00dc95 100644
--- a/pkgs/by-name/az/azure-cli/extensions-generated.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-generated.nix
@@ -1081,9 +1081,9 @@
   };
   workloads = mkAzExtension rec {
     pname = "workloads";
-    version = "1.1.0b2";
+    version = "1.1.0b3";
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/workloads-${version}-py3-none-any.whl";
-    sha256 = "716ec3db6d1d637da3d0255e83406aed3acd26b83405bbcadc4d30e1110beea3";
+    sha256 = "a7373b2d3766c43b3caeafc0eddbb492429750b62c78f767760b9b0b42363206";
     description = "Microsoft Azure Command-Line Tools Workloads Extension";
   };
 
