From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] test.cuda: fix broken eval
Date: Thu, 23 Nov 2023 09:35:49 +0000
Message-ID: <269403.patch.8f99d0a57174@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/8f99d0a571743bc9a01916700b1bfbdf40ec0bd3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/cuda/default.nix b/pkgs/test/cuda/default.nix
index c7b790e35e25..0c2860f38ce3 100644
--- a/pkgs/test/cuda/default.nix
+++ b/pkgs/test/cuda/default.nix
@@ -25,4 +25,6 @@ rec {
     cuda-library-samples_cudatoolkit_11_2
     cuda-library-samples_cudatoolkit_11_3
     cuda-library-samples_cudatoolkit_11_4;
+
+  __attrsFailEvaluation = true;
 }
