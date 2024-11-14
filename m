From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jikken: 0.8.0 -> 0.8.1-develop
Date: Thu, 14 Nov 2024 01:31:44 +0000
Message-ID: <355791.patch.d6878f639b4b@nixpkgs.nixlore.dev>
In-Reply-To: <355791@nixpkgs.nixlore.dev>
References: <355791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355791/commits/d6878f639b4bd23aeb8f3a9775831bfd221cf080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jikken/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ji/jikken/package.nix b/pkgs/by-name/ji/jikken/package.nix
index 15a96f7516a1..f09099a58b68 100644
--- a/pkgs/by-name/ji/jikken/package.nix
+++ b/pkgs/by-name/ji/jikken/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "jikken";
-  version = "0.8.0";
+  version = "0.8.1-develop";
 
   src = fetchFromGitHub {
     owner = "jikkenio";
     repo = "jikken";
     rev = "v${version}";
-    hash = "sha256-e1n5Q1bF/n9ELA93ucdaIeXx3LPhd7cWkLxWRRdGlo4=";
+    hash = "sha256-qvBYYcGIdww8k8DiShqOhfOAwmnpDS1q9sAfB4O2pIQ=";
   };
 
-  cargoHash = "sha256-DALY88q5xsjnoaGJxnVWx/5v4yE80+HNGT/vdFdzkXk=";
+  cargoHash = "sha256-PVkSsCRlDGGyCfTLpXIMtF0OIo2bIFjUUekxIMliEXQ=";
 
   nativeBuildInputs = [ pkg-config ];
 
