From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tokio-console: 0.1.10 -> 0.1.12
Date: Mon, 14 Oct 2024 09:16:11 +0000
Message-ID: <348487.patch.93d49f027f49@nixpkgs.nixlore.dev>
In-Reply-To: <348487@nixpkgs.nixlore.dev>
References: <348487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348487/commits/93d49f027f490d8dba5072f7a7bc2bac9eedcfbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/tokio-console/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
index 03775abeeb51..b6723e9fa389 100644
--- a/pkgs/development/tools/tokio-console/default.nix
+++ b/pkgs/development/tools/tokio-console/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tokio-console";
-  version = "0.1.10";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "tokio-rs";
     repo = "console";
     rev = "tokio-console-v${version}";
-    hash = "sha256-sjfdxOeaNANYJuJMjZ/tCGc2mWM+98d8yPHAVSl4cF4=";
+    hash = "sha256-rNJ8hUbzJpqzipfNCvtedtLPUagFH+n/O2mp+3BZkJY=";
   };
 
-  cargoHash = "sha256-86KQpRpYSCQs6SUeG0HV26b58x/QUyovoL+5fg8JCOI=";
+  cargoHash = "sha256-EMoNTcmq2YSyIvkaP6NG3RUM8sUnqrYHq7qX/67hjZE=";
 
   buildAndTestSubdir = "tokio-console";
 
