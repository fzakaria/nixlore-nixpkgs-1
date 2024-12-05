From: "cloudripper" <70971768+cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intentrace: 0.2.6 -> 0.3.2
Date: Thu, 05 Dec 2024 02:02:20 +0000
Message-ID: <361936.patch.dce788f08008@nixpkgs.nixlore.dev>
In-Reply-To: <361936@nixpkgs.nixlore.dev>
References: <361936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361936/commits/dce788f08008b5010c1d1f4e8c346e50efb1d8eb
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intentrace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intentrace/package.nix b/pkgs/by-name/in/intentrace/package.nix
index fb600e8bf41b..10062f96ef28 100644
--- a/pkgs/by-name/in/intentrace/package.nix
+++ b/pkgs/by-name/in/intentrace/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "0.2.6";
+  version = "0.3.2";
 in
 rustPlatform.buildRustPackage {
   inherit version;
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage {
     owner = "sectordistrict";
     repo = "intentrace";
     rev = "refs/tags/v${version}";
-    hash = "sha256-e47hauVg5Ncp0C5y6RkfKfxMHbBvpKrVoUq3aJxTf2E=";
+    hash = "sha256-MVOQQfHQZtHJX/JEdCMxosyiUzSN1yjmuUkpwE7Fn4Y=";
   };
 
-  cargoHash = "sha256-MAbOEJdMkt6efTGdmimMpYAx39JnQlnOlbIHIGICgp8=";
+  cargoHash = "sha256-Bq5YsOf/saUH5xn6RhSzp50yH8cyBJ3JClPmRBkM5rg=";
 
   meta = {
     description = "Prettified Linux syscall tracing tool (like strace)";
