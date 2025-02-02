From: "Oughie" <montgalletsabinpantin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clock-rs: 0.1.213 -> 0.1.214
Date: Sun, 02 Feb 2025 13:30:30 +0000
Message-ID: <378820.patch.9c2e004a562e@nixpkgs.nixlore.dev>
In-Reply-To: <378820@nixpkgs.nixlore.dev>
References: <378820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378820/commits/9c2e004a562ed584310aa97854687371a92f29e9
X-GitHub-Login: Oughie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clock-rs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
index 089223d9093b..dc657cba17c9 100644
--- a/pkgs/by-name/cl/clock-rs/package.nix
+++ b/pkgs/by-name/cl/clock-rs/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "clock-rs";
-  version = "0.1.213";
+  version = "0.1.214";
 
   src = fetchFromGitHub {
     owner = "Oughie";
     repo = "clock-rs";
     tag = "v${version}";
-    sha256 = "06spnadlgy7902bqhhi6019ay5y55qfrarsfidp938icali9q5pi";
+    sha256 = "sha256-D0Wywl20TFIy8aQ9UkcI6T+5huyRuCCPc+jTeXsZd8g=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-3XIPrKt6oYugIo5erBE/od55AvBGEZe46l8DMXhhzF4=";
+  cargoHash = "sha256-W4m4JffqNwebGWYNsMF6U0bDroqXJAixmcmqcqYjyzw=";
 
   meta = {
     description = "Modern, digital clock that effortlessly runs in your terminal";
@@ -24,9 +24,9 @@ rustPlatform.buildRustPackage rec {
       clock-rs is a terminal-based clock written in Rust, designed to be a new alternative to tty-clock.
       It supports all major platforms and offers several improvements, which include:
 
-      The use of a single configuration file to manage its settings, with the ability to overwrite them through the command line,
-      Many additional features such as a timer and a stopwatch,
-      And greater flexibility as well as better user experience!
+      - The use of a single configuration file to manage its settings, with the ability to overwrite them through the command line,
+      - Many additional features such as a timer and a stopwatch,
+      - And greater flexibility as well as better user experience!
     '';
     homepage = "https://github.com/Oughie/clock-rs";
     license = lib.licenses.asl20;
