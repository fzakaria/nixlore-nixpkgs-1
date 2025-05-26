From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.huggingface-hub: add hf-xet as optional dependency
Date: Mon, 26 May 2025 09:43:20 +0000
Message-ID: <411067.patch.803df81ac7ff@nixpkgs.nixlore.dev>
In-Reply-To: <411067@nixpkgs.nixlore.dev>
References: <411067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411067/commits/803df81ac7fff0388d202e82bcfb68cb3848b3ee
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/huggingface-hub/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index 7f0f3155bbf8..a97b354d2a32 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -25,6 +25,8 @@
   safetensors,
   # hf_transfer
   hf-transfer,
+  # hf_xet
+  hf-xet,
   # fastai
   toml,
   fastai,
@@ -93,7 +95,7 @@ buildPythonPackage rec {
       keras
     ];
     hf_xet = [
-      # hf-xet (unpackaged)
+      hf-xet
     ];
   };
 
