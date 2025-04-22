From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-smartctl-exporter: 0.13.0 -> 0.14.0
Date: Tue, 22 Apr 2025 15:18:23 +0000
Message-ID: <400869.patch.3ae70f368220@nixpkgs.nixlore.dev>
In-Reply-To: <400869@nixpkgs.nixlore.dev>
References: <400869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400869/commits/3ae70f3682209eb4c4f1c807dbdad819827edfe9
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/prometheus-community/smartctl_exporter/releases/tag/v0.14.0
---
 pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix b/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
index 7955ff2ca6f9..6a3547a37f91 100644
--- a/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "smartctl_exporter";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-0WppsqDl4nKa6s/dyX9zsUzoqAgStDSBWMM0eolTPdk=";
+    hash = "sha256-9woQgqkPYKMu8p35aeSv3ua1l35BuMzFT4oCVpmyG2E=";
   };
 
-  vendorHash = "sha256-Sy/lm55NAhYDdVLli5yQpoRVieJU8RJDRFzd4Len6eg=";
+  vendorHash = "sha256-bDO7EgCjmObNaYHllczDKuFyKTKH0iCFDSLke6VMsHI=";
 
   postPatch = ''
     substituteInPlace main.go README.md \
