From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitama-cpp-result: 9.3.0 -> 10.0.4
Date: Sun, 05 Jan 2025 01:46:11 +0000
Message-ID: <371035.patch.f941b5323c65@nixpkgs.nixlore.dev>
In-Reply-To: <371035@nixpkgs.nixlore.dev>
References: <371035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371035/commits/f941b5323c65781cfe2d0c0ed3b25d9071a9cd85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitama-cpp-result/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mitama-cpp-result/package.nix b/pkgs/by-name/mi/mitama-cpp-result/package.nix
index cda102a736ce..3e7770a0fbf5 100644
--- a/pkgs/by-name/mi/mitama-cpp-result/package.nix
+++ b/pkgs/by-name/mi/mitama-cpp-result/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mitama-cpp-result";
-  version = "9.3.0";
+  version = "10.0.4";
 
   src = fetchFromGitHub {
     owner = "LoliGothick";
     repo = "mitama-cpp-result";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CWYVPpmPIZZTsqXKh+Ft3SlQ4C9yjUof1mJ8Acn5kmM=";
+    hash = "sha256-EpCLUeDx8RQQWAkv5To9905RI3/svbW6gzHLcFiNbtQ=";
   };
 
   nativeBuildInputs = [
