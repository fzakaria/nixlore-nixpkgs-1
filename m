From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/intel-lpmd: add Arrow Lake-H config
Date: Fri, 11 Dec 2026 03:49:51 +0000
Message-ID: <600612.patch.7afaba8f1fe4@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/7afaba8f1fe4d7de0679f0c5f7de900fe0216c62
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/intel-lpmd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
index 76e2128ecf3a..f45936c4a5ca 100644
--- a/nixos/modules/services/hardware/intel-lpmd.nix
+++ b/nixos/modules/services/hardware/intel-lpmd.nix
@@ -12,6 +12,7 @@ let
     "intel_lpmd_config_F6_M170.xml"
     "intel_lpmd_config_F6_M181.xml"
     "intel_lpmd_config_F6_M189.xml"
+    "intel_lpmd_config_F6_M197.xml"
     "intel_lpmd_config_F6_M204.xml"
     "intel_lpmd_config_F6_M213.xml"
     "process_cpuset.xml"
