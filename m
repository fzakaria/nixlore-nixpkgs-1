From: "Oughie" <123173954+Oughie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clock-rs: 0.1.214 -> 0.1.215
Date: Mon, 21 Apr 2025 22:41:40 +0000
Message-ID: <400674.patch.bf1e68a59b21@nixpkgs.nixlore.dev>
In-Reply-To: <400674@nixpkgs.nixlore.dev>
References: <400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400674/commits/bf1e68a59b21d4aa7324262c12be9f8b4c381f58
X-GitHub-Login: Oughie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clock-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
index dc657cba17c9..b6047daa75d7 100644
--- a/pkgs/by-name/cl/clock-rs/package.nix
+++ b/pkgs/by-name/cl/clock-rs/package.nix
@@ -6,17 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "clock-rs";
-  version = "0.1.214";
+  version = "0.1.215";
 
   src = fetchFromGitHub {
     owner = "Oughie";
     repo = "clock-rs";
     tag = "v${version}";
-    sha256 = "sha256-D0Wywl20TFIy8aQ9UkcI6T+5huyRuCCPc+jTeXsZd8g=";
+    sha256 = "sha256-uDEvJqaaBNRxohYqHE6qfqUF07ynRvGwJKWbYfgPEvg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-W4m4JffqNwebGWYNsMF6U0bDroqXJAixmcmqcqYjyzw=";
+  cargoHash = "sha256-Zry6mkOUdEgC95Y3U3RCXPJUsmaSoRPlHvUThI92GQU=";
 
   meta = {
     description = "Modern, digital clock that effortlessly runs in your terminal";
