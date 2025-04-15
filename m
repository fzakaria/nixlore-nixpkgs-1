From: "Samyak S Sarnayak" <samyak201@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k9s: 0.40.10 -> 0.50.3
Date: Tue, 15 Apr 2025 18:37:48 +0000
Message-ID: <398938.patch.9bbf87016d50@nixpkgs.nixlore.dev>
In-Reply-To: <398938@nixpkgs.nixlore.dev>
References: <398938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398938/commits/9bbf87016d5071e3ba85b62fbd46cb43db0c261f
X-GitHub-Login: Samyak2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/derailed/k9s/releases/tag/v0.50.0
https://github.com/derailed/k9s/releases/tag/v0.50.1
https://github.com/derailed/k9s/releases/tag/v0.50.2
https://github.com/derailed/k9s/releases/tag/v0.50.3
---
 pkgs/by-name/k9/k9s/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 20677c9c43be..0185f85151d5 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "k9s";
-  version = "0.40.10";
+  version = "0.50.3";
 
   src = fetchFromGitHub {
     owner = "derailed";
     repo = "k9s";
     rev = "v${version}";
-    hash = "sha256-QGymGiTHT3Qnf9l/hhE3lgJ7TBBjKMe2k1aJ32khU0E=";
+    hash = "sha256-kv52OcQqi88kdGuWjZxE3+tSANOpTSbATrmJitUUicA=";
   };
 
   ldflags = [
@@ -32,7 +32,7 @@ buildGoModule rec {
 
   proxyVendor = true;
 
-  vendorHash = "sha256-jAxrOdQcMIH7uECKGuuiTZlyV4aJ/a76IuKGouWg/r4=";
+  vendorHash = "sha256-FliIL1yMEvsvrjemaV5B++6OBQMXU/9EvBD1hiEwnnw=";
 
   # TODO investigate why some config tests are failing
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
