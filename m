From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.vllm: add opencv-python-headless dependency
Date: Mon, 03 Feb 2025 19:14:40 +0000
Message-ID: <379165.patch.e70ebe98290f@nixpkgs.nixlore.dev>
In-Reply-To: <379165@nixpkgs.nixlore.dev>
References: <379165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379165/commits/e70ebe98290f464f3020fb81844416d2350eae58
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 7441e5eeef3e..2963db2c641b 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -55,6 +55,7 @@
   oneDNN,
   blake3,
   depyf,
+  opencv-python-headless,
 
   config,
 
@@ -294,6 +295,7 @@ buildPythonPackage rec {
       lm-format-enforcer
       numpy
       openai
+      opencv-python-headless
       outlines
       pandas
       prometheus-fastapi-instrumentator
