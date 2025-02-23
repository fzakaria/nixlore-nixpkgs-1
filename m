From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] darwin.PowerManagement: 1740.0.7 -> 1740.60.27
Date: Sun, 23 Feb 2025 15:59:02 +0000
Message-ID: <384543.patch.f150d7c4ab88@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/f150d7c4ab88db802a348ef788ebde5b351e719f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bea823e65c4b98254963933b51115a0035e94385)
---
 .../darwin/apple-source-releases/PowerManagement/package.nix  | 2 +-
 pkgs/os-specific/darwin/apple-source-releases/versions.json   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix b/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
index 91319a49644d..231d0ffb562f 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/PowerManagement/package.nix
@@ -20,7 +20,7 @@ in
 mkAppleDerivation {
   releaseName = "PowerManagement";
 
-  xcodeHash = "sha256-yonvCPa4lJZ9VOO5BIcd0fLsnr0n2v/SHrLTlAJq+q0=";
+  xcodeHash = "sha256-l6lm8aaiJg4H2BQVCjlFldpfhnmPAlsiMK7Cghzuh1E=";
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 3c0fe6ea508f..c8fdfff14d20 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -16,8 +16,8 @@
     "version": "125"
   },
   "PowerManagement": {
-    "hash": "sha256-BBEh2+ldmT+8tFvKcTp+4A253hxbUrmY3j7omBXRYf0=",
-    "version": "1740.0.7"
+    "hash": "sha256-APkvbp0FhNrypQcDUuREUYOnNLOZGOKhsj5JLcDgvAU=",
+    "version": "1740.60.27"
   },
   "adv_cmds": {
     "hash": "sha256-alJOcKeHmIh67ZmN7/YdIouCP/qzakkhimsuZaOkr+c=",
