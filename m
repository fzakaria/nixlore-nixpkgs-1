From: "Break Yang" <BreakDS@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update pkgs/development/python-modules/flashinfer/default.nix
Date: Sun, 18 May 2025 23:39:04 +0000
Message-ID: <408555.patch.427d00982483@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555/commits/427d00982483b773be765febf71513925ec0eed3
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Connor Baker <ConnorBaker01@Gmail.com>
---
 .../python-modules/flashinfer/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index fb2004be007f..09b74b3ba3c8 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -88,13 +88,13 @@ buildPythonPackage {
 
   meta = with lib; {
     homepage = "https://flashinfer.ai/";
-    description = ''
-      ;
-            FlashInfer is a library and kernel generator for Large Language Models
-            that provides high-performance implementation of LLM GPU kernels such as
-            FlashAttention, PageAttention and LoRA. FlashInfer focus on LLM serving
-            and inference, and delivers state-of-the-art performance across diverse
-            scenarios.
+    description = "Library and kernel generator for Large Language Models";
+    longDescription = ''
+      FlashInfer is a library and kernel generator for Large Language Models
+      that provides high-performance implementation of LLM GPU kernels such as
+      FlashAttention, PageAttention and LoRA. FlashInfer focus on LLM serving
+      and inference, and delivers state-of-the-art performance across diverse
+      scenarios.
     '';
     license = licenses.asl20;
     maintainers = with maintainers; [ breakds ];
