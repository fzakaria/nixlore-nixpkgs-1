From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] keycloak-metrics-spi: 6.0.0 -> 7.0.0
Date: Sat, 12 Apr 2025 09:45:13 +0000
Message-ID: <398102.patch.972ec41344d4@nixpkgs.nixlore.dev>
In-Reply-To: <398102@nixpkgs.nixlore.dev>
References: <398102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398102/commits/972ec41344d428e958515accc0c053fa1ccf9eb3
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/aerogear/keycloak-metrics-spi/releases/tag/7.0.0
Full changelog: https://github.com/aerogear/keycloak-metrics-spi/compare/6.0.0...7.0.0
---
 pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
index a595dab70333..3fd55c94cf6b 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
@@ -6,16 +6,16 @@
 
 maven.buildMavenPackage rec {
   pname = "keycloak-metrics-spi";
-  version = "6.0.0";
+  version = "7.0.0";
 
   src = fetchFromGitHub {
     owner = "aerogear";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-MMonBRau8FpfCqija6NEdvp4zJfEub2Kwk4MA7FYWHI=";
+    hash = "sha256-C6ueYhSMVMGpjHF5QQj9jfaS9sGTZ3wKZq2xmNgTmAg=";
   };
 
-  mvnHash = "sha256-u+UAbKDqtlBEwrzh6LRgs8sZfMZ1u2TAluzOxsBrb/k=";
+  mvnHash = "sha256-oHMkzXHR4mETH6VsxhFuap3AcjvTXytNkKlLY/mzT3g=";
 
   installPhase = ''
     runHook preInstall
