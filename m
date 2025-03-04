From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector-builder: 0.120.0 -> 0.121.0
Date: Tue, 04 Mar 2025 14:29:34 +0000
Message-ID: <387020.patch.8ff84523e496@nixpkgs.nixlore.dev>
In-Reply-To: <387020@nixpkgs.nixlore.dev>
References: <387020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387020/commits/8ff84523e49696392f25aa0784b184f82e8c8af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentelemetry-collector/builder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
index 1c0f59f2d54f..07321936cc77 100644
--- a/pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -7,17 +7,17 @@ buildGoModule rec {
   pname = "ocb";
   # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
   # whenever that version changes.
-  version = "0.120.0";
+  version = "0.121.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "cmd/builder/v${version}";
-    hash = "sha256-rGRo72Dsif11A0UaLktZS2r+9MToI6esnRGtODr2tHU=";
+    hash = "sha256-rsKkq70vAes99h9HbAiWJhlIC8rbeNHYdlBNO34fO34=";
   };
 
   sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-bfX43zWp3Zo627H/Zfhzy0R87ShXuP637JX4d5mVwsQ=";
+  vendorHash = "sha256-vyCp/XR92RNNkoPh5tTDsdWcI2DDiLKy8Kj09ZmFCY4=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
