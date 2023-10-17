From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] lib.licenses: add NVIDIA licenses
Date: Tue, 17 Oct 2023 21:14:47 +0000
Message-ID: <261720.patch.f5b455ef3eff@nixpkgs.nixlore.dev>
In-Reply-To: <261720@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720/commits/f5b455ef3eff6d13c50dcf5af7d848644fe77442
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d9555ca66cb9..e6005c3baef7 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -877,6 +877,18 @@ in mkLicense lset) ({
     fullName = "Non-Profit Open Software License 3.0";
   };
 
+  nvidiaCuda = {
+    fullName = "CUDA Toolkit Supplement to Software License Agreement for NVIDIA Software Development Kits";
+    url = "https://docs.nvidia.com/cuda/eula/index.html#cuda-toolkit-supplement-license-agreement";
+    free = false;
+  };
+
+  nvidiaCudnn = {
+    fullName = "cuDNN Supplement to Software License Agreement for NVIDIA Software Development Kits";
+    url = "https://docs.nvidia.com/deeplearning/sdk/cudnn-sla/index.html#supplement";
+    free = false;
+  };
+
   obsidian = {
     fullName = "Obsidian End User Agreement";
     url = "https://obsidian.md/eula";
