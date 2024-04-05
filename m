From: "iliana etaoin" <iliana@buttslol.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maa-assistant-arknights: correct license metadata
Date: Fri, 05 Apr 2024 21:13:31 +0000
Message-ID: <301930.patch.351bff3cfc87@nixpkgs.nixlore.dev>
In-Reply-To: <301930@nixpkgs.nixlore.dev>
References: <301930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301930/commits/351bff3cfc879a98b0c76cb5b9de2d4e93fde4ef
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Cryolitia/FastDeploy/blob/master/LICENSE
---
 pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index c4ccfc7566b9..a8a4b2f53160 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -68,7 +68,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     description = "MaaAssistantArknights stripped-down version of FastDeploy";
     homepage = "https://github.com/MaaAssistantArknights/FastDeploy";
     platforms = platforms.linux;
-    license = licenses.apsl20;
+    license = licenses.asl20;
     broken = cudaSupport && stdenv.hostPlatform.system != "x86_64-linux";
   };
 })
