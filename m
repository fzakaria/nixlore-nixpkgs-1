From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oboete: 0.1.2 -> 0.1.3
Date: Fri, 05 Jul 2024 08:26:12 +0000
Message-ID: <324769.patch.95f02552459a@nixpkgs.nixlore.dev>
In-Reply-To: <324769@nixpkgs.nixlore.dev>
References: <324769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324769/commits/95f02552459a48ac0f5a76d67c080070908bdc46
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mariinkys/oboete/compare/refs/tags/0.1.2...0.1.3

Changelog: https://github.com/mariinkys/oboete/releases/tag/0.1.3
---
 pkgs/by-name/ob/oboete/Cargo.lock  | 2 +-
 pkgs/by-name/ob/oboete/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/oboete/Cargo.lock b/pkgs/by-name/ob/oboete/Cargo.lock
index c9c08eec2fbf..0585e3c0f82b 100644
--- a/pkgs/by-name/ob/oboete/Cargo.lock
+++ b/pkgs/by-name/ob/oboete/Cargo.lock
@@ -3445,7 +3445,7 @@ dependencies = [
 
 [[package]]
 name = "oboete"
-version = "0.1.2"
+version = "0.1.3"
 dependencies = [
  "ashpd",
  "dirs",
diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
index 53c0a32a9926..85bb9de515f1 100644
--- a/pkgs/by-name/ob/oboete/package.nix
+++ b/pkgs/by-name/ob/oboete/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "oboete";
-  version = "0.1.2";
+  version = "0.1.3";
 
   src = fetchFromGitHub {
     owner = "mariinkys";
     repo = "oboete";
     rev = "refs/tags/${version}";
-    hash = "sha256-FVdE5ZI6kqT9OeZ9mZusdOYRBTnAzntd7xlIMS1MUzM=";
+    hash = "sha256-6JwIwWcei4hbHZsfTNHMKQVTj5CcPRIS+QR0PY3yhvg=";
   };
 
   cargoLock = {
