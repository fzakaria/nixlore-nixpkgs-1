From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teleport_16: 16.4.6 -> 16.4.8
Date: Fri, 22 Nov 2024 03:05:35 +0000
Message-ID: <358048.patch.577e342404b1@nixpkgs.nixlore.dev>
In-Reply-To: <358048@nixpkgs.nixlore.dev>
References: <358048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358048/commits/577e342404b1f6ec88ae9dd9b5d4c1260b43d41e
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/16/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/teleport/16/default.nix b/pkgs/servers/teleport/16/default.nix
index ecd714d77d06..8486fd65d1f4 100644
--- a/pkgs/servers/teleport/16/default.nix
+++ b/pkgs/servers/teleport/16/default.nix
@@ -1,9 +1,9 @@
 { wasm-bindgen-cli, ... }@args:
 import ../generic.nix (args // {
-  version = "16.4.6";
-  hash = "sha256-TdOCFs6YeqINM8aPryrjYPaXEjc/gIqu7kzVYDnMsjg=";
-  vendorHash = "sha256-iyYfht0aB9Vv2hsaqrieFHXbDhlotKQYfLn4JFqpve8=";
-  pnpmHash = "sha256-NF45Wp4itYud01VzxC8bRHZ3xZ1T1du1QmZTDMS5nOk=";
+  version = "16.4.8";
+  hash = "sha256-izOmea4FP93OvGWi/JlLUZJ9e38d4AfhvusVHj0MWVU=";
+  vendorHash = "sha256-xA8Pbf6D2DKU8wztU+pCh3fizIfBVp9wc1zzAg48YcY=";
+  pnpmHash = "sha256-+/5dgjxevJwos35txvu+R53FMp3Pp9yxv8YFCuBaNCU=";
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes = {
