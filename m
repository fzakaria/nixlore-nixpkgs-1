From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.licenses: nvidia*: add shortName-s
Date: Tue, 17 Oct 2023 21:14:53 +0000
Message-ID: <261720.patch.4eada881138c@nixpkgs.nixlore.dev>
In-Reply-To: <261720@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720/commits/4eada881138c2dbac233b8cb49ae3c9f42e80cf2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                          | 1 +
 pkgs/development/libraries/science/math/cudnn/generic.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index f8f596a66cdb..a90bab0b15dd 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -878,6 +878,7 @@ in mkLicense lset) ({
   };
 
   nvidiaCuda = {
+    shortName = "CUDA EULA";
     fullName = "CUDA Toolkit End User License Agreement (EULA)";
     url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
     free = false;
diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index b34dbae336dc..b9f101d80fa3 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -154,6 +154,7 @@ in
       homepage = "https://developer.nvidia.com/cudnn";
       sourceProvenance = with sourceTypes; [binaryNativeCode];
       license = {
+        shortName = "cuDNN EULA";
         fullName = "NVIDIA cuDNN Software License Agreement (EULA)";
         url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
         free = false;
